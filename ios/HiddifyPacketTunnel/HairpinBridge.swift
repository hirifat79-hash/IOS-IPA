import Foundation
import CommonCrypto
import Darwin

/// Local SOCKS5 -> Backend Hairpin Modify-Only Bridge for iOS NEPacketTunnelProvider.
///
/// Packet flow:
///   Game -> utun -> sing-box -> 127.0.0.1:10809 (HairpinBridge)
///     -> Backend VPS (FLHP UDP / 0xF2 TCP: modify/sniff only, no upstream)
///     -> HairpinBridge (Extension socket) -> Game Server (sees phone ISP IP)
///   Game Server -> HairpinBridge (Extension socket)
///     -> Backend VPS (S2C modify/inject)
///     -> HairpinBridge -> sing-box -> utun -> Game
final class HairpinBridge {
    static let localPort: UInt16 = 10809
    private static let flhpMagic: [UInt8] = [0x46, 0x4C, 0x48, 0x50] // "FLHP"
    private static let handshakeSecret = Data("FW_X64_9F3A7C2E1B8D4056A1C9E7B2D".utf8)
    private static let iosAppIdentity = Data("ios:com.wirebox.app".utf8)
    private static let nonGamePorts: Set<UInt16> = [53, 80, 443, 3478, 5228, 8080, 8443]

    struct BackendTarget {
        let host: String
        let port: UInt16
        let username: String
        let password: String
    }

    // MARK: - Config Rewriting

    static func prepareConfigAndExtractTarget(configPath: String) -> BackendTarget? {
        let fm = FileManager.default
        guard fm.fileExists(atPath: configPath),
              let currentText = try? String(contentsOfFile: configPath, encoding: .utf8) else {
            return nil
        }

        let origPath = configPath + ".falcon_orig"
        let sourceText: String
        if currentText.contains("127.0.0.1:\(localPort)") ||
            currentText.contains("\"server_port\":\(localPort)") ||
            currentText.contains("\"server_port\": \(localPort)") {
            guard fm.fileExists(atPath: origPath),
                  let origText = try? String(contentsOfFile: origPath, encoding: .utf8) else {
                return nil
            }
            sourceText = origText
        } else {
            try? currentText.write(toFile: origPath, atomically: true, encoding: .utf8)
            sourceText = currentText
        }

        let trimmed = sourceText.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.hasPrefix("{") {
            return extractAndRewriteSingboxJson(jsonText: trimmed, outPath: configPath)
        }
        return extractAndRewriteUriList(text: sourceText, outPath: configPath)
    }

    private static func extractAndRewriteSingboxJson(jsonText: String, outPath: String) -> BackendTarget? {
        guard let data = jsonText.data(using: .utf8),
              var root = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
              var outbounds = root["outbounds"] as? [[String: Any]] else {
            return nil
        }

        var target: BackendTarget?
        var targetTag = "proxy"

        for i in 0..<outbounds.count {
            var ob = outbounds[i]
            guard let type = (ob["type"] as? String)?.lowercased(),
                  type == "socks" || type == "hysteria2" || type == "http",
                  let srv = ob["server"] as? String,
                  srv != "127.0.0.1", srv != "::1" else {
                continue
            }
            let portVal = (ob["server_port"] as? NSNumber)?.uint16Value ?? 1080
            let user = (ob["username"] as? String) ?? (ob["password"] as? String) ?? ""
            let pass = (ob["password"] as? String) ?? user
            targetTag = (ob["tag"] as? String) ?? "proxy"
            target = BackendTarget(host: srv, port: type == "socks" ? portVal : 1080, username: user, password: pass)

            ob["type"] = "socks"
            ob["server"] = "127.0.0.1"
            ob["server_port"] = Int(localPort)
            ob.removeValue(forKey: "username")
            ob.removeValue(forKey: "password")
            ob.removeValue(forKey: "tls")
            ob.removeValue(forKey: "up_mbps")
            ob.removeValue(forKey: "down_mbps")
            ob.removeValue(forKey: "obfs")
            ob["version"] = "5"
            outbounds[i] = ob
            break
        }

        guard let found = target else { return nil }
        root["outbounds"] = outbounds

        var route = (root["route"] as? [String: Any]) ?? [:]
        route["final"] = targetTag
        if let oldRules = route["rules"] as? [[String: Any]] {
            var kept: [[String: Any]] = []
            for var rObj in oldRules {
                let action = (rObj["action"] as? String) ?? ""
                let proto = (rObj["protocol"] as? String) ?? ""
                if action == "hijack-dns" || proto == "dns" {
                    if (rObj["outbound"] as? String) == "direct" {
                        rObj["outbound"] = targetTag
                    }
                    kept.append(rObj)
                }
            }
            route["rules"] = kept
        }
        root["route"] = route

        if var dns = root["dns"] as? [String: Any],
           var servers = dns["servers"] as? [[String: Any]] {
            for i in 0..<servers.count {
                if (servers[i]["detour"] as? String) == "direct" {
                    servers[i]["detour"] = targetTag
                }
            }
            dns["servers"] = servers
            root["dns"] = dns
        }

        if let outData = try? JSONSerialization.data(withJSONObject: root, options: [.prettyPrinted]) {
            try? outData.write(to: URL(fileURLWithPath: outPath))
        }
        return found
    }

    private static func extractAndRewriteUriList(text: String, outPath: String) -> BackendTarget? {
        let lines = text.components(separatedBy: .newlines)
        var target: BackendTarget?
        var rewritten: [String] = []
        rewritten.reserveCapacity(lines.count)

        for line in lines {
            let t = line.trimmingCharacters(in: .whitespacesAndNewlines)
            if target == nullCheck(), t.lowercased().hasPrefix("socks://"),
               let parsed = parseSocksUri(t) {
                target = parsed
                rewritten.append("socks://127.0.0.1:\(localPort)#WireBox")
                continue
            }
            rewritten.append(line)
        }
        guard let found = target else { return nil }
        try? rewritten.joined(separator: "\n").write(toFile: outPath, atomically: true, encoding: .utf8)
        return found
    }

    private static func nullCheck() -> BackendTarget? { nil }

    private static func parseSocksUri(_ uri: String) -> BackendTarget? {
        guard let schemeRange = uri.range(of: "://") else { return nil }
        let noScheme = String(uri[schemeRange.upperBound...])
        let beforeFrag = noScheme.components(separatedBy: "#").first ?? noScheme
        let hostPort: String
        let authPart: String
        if let atIdx = beforeFrag.lastIndex(of: "@") {
            authPart = String(beforeFrag[..<atIdx])
            hostPort = String(beforeFrag[beforeFrag.index(after: atIdx)...])
        } else {
            authPart = ""
            hostPort = beforeFrag
        }
        let hpParts = hostPort.split(separator: ":", maxSplits: 1)
        guard let host = hpParts.first.map(String.init), !host.isEmpty else { return nil }
        let port = hpParts.count > 1 ? (UInt16(hpParts[1]) ?? 1080) : 1080

        var user = ""
        var pass = ""
        if !authPart.isEmpty {
            let decoded: String
            if authPart.contains(":") {
                decoded = authPart
            } else if let d = Data(base64Encoded: authPart), let s = String(data: d, encoding: .utf8) {
                decoded = s
            } else {
                decoded = authPart
            }
            let up = decoded.split(separator: ":", maxSplits: 1)
            user = up.first.map(String.init) ?? ""
            pass = up.count > 1 ? String(up[1]) : user
        }
        return BackendTarget(host: host, port: port, username: user, password: pass)
    }

    // MARK: - Crypto Helpers

    private static func hmac16(prefix: String, clientNonce: Data, serverNonce: Data, token: Data) -> Data {
        var msg = Data(prefix.utf8)
        msg.append(iosAppIdentity)
        msg.append(clientNonce)
        msg.append(serverNonce)
        msg.append(token)
        var out = [UInt8](repeating: 0, count: Int(CC_SHA256_DIGEST_LENGTH))
        handshakeSecret.withUnsafeBytes { keyPtr in
            msg.withUnsafeBytes { msgPtr in
                CCHmac(CCHmacAlgorithm(kCCHmacAlgSHA256), keyPtr.baseAddress, handshakeSecret.count, msgPtr.baseAddress, msg.count, &out)
            }
        }
        return Data(out.prefix(16))
    }

    private static func randomBytes(_ count: Int) -> Data {
        var bytes = [UInt8](repeating: 0, count: count)
        _ = SecRandomCopyBytes(kSecRandomDefault, count, &bytes)
        return Data(bytes)
    }

    // MARK: - Instance State

    private let backendHost: String
    private let backendPort: UInt16
    private let username: String
    private let password: String
    private let listenPort: UInt16

    private let stateLock = NSLock()
    private let backendTcpWriteLock = NSLock()
    private let flowsLock = NSLock()

    private var running = false
    private var nextFlowId: Int32 = 1
    private var localListenFd: Int32 = -1
    private var backendTcpFd: Int32 = -1
    private var backendUdpFd: Int32 = -1
    private var backendUdpPort: UInt16
    private var sessionToken = Data(repeating: 0, count: 8)
    private var backendAddrStorage = sockaddr_in()

    private final class TcpFlow {
        let flowId: Int32
        let singboxFd: Int32
        let remoteFd: Int32
        let dstIp4: [UInt8]
        let dstPort: UInt16
        var closed = false
        private let lock = NSLock()

        init(flowId: Int32, singboxFd: Int32, remoteFd: Int32, dstIp4: [UInt8], dstPort: UInt16) {
            self.flowId = flowId
            self.singboxFd = singboxFd
            self.remoteFd = remoteFd
            self.dstIp4 = dstIp4
            self.dstPort = dstPort
        }

        func close() {
            lock.lock()
            defer { lock.unlock() }
            if closed { return }
            closed = true
            Darwin.shutdown(singboxFd, SHUT_RDWR)
            Darwin.close(singboxFd)
            Darwin.shutdown(remoteFd, SHUT_RDWR)
            Darwin.close(remoteFd)
        }
    }

    private final class UdpFlow {
        let flowId: Int32
        let dstIp4: [UInt8]
        let dstPort: UInt16
        let gameFd: Int32
        let localUdpFd: Int32
        var singboxAddr: sockaddr_in
        var closed = false
        private let lock = NSLock()

        init(flowId: Int32, dstIp4: [UInt8], dstPort: UInt16, gameFd: Int32, localUdpFd: Int32, singboxAddr: sockaddr_in) {
            self.flowId = flowId
            self.dstIp4 = dstIp4
            self.dstPort = dstPort
            self.gameFd = gameFd
            self.localUdpFd = localUdpFd
            self.singboxAddr = singboxAddr
        }

        func close() {
            lock.lock()
            defer { lock.unlock() }
            if closed { return }
            closed = true
            Darwin.close(gameFd)
        }
    }

    private var tcpFlows: [Int32: TcpFlow] = [:]
    private var udpFlows: [Int32: UdpFlow] = [:]

    init(target: BackendTarget, listenPort: UInt16 = HairpinBridge.localPort) {
        self.backendHost = target.host
        self.backendPort = target.port
        self.username = target.username
        self.password = target.password
        self.listenPort = listenPort
        self.backendUdpPort = target.port
    }

    func start() {
        stateLock.lock()
        if running {
            stateLock.unlock()
            return
        }
        running = true
        stateLock.unlock()

        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            self?.backendSessionLoop()
        }
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            self?.localSocksAcceptLoop()
        }
    }

    func stop() {
        stateLock.lock()
        if !running {
            stateLock.unlock()
            return
        }
        running = false
        let lfd = localListenFd
        localListenFd = -1
        stateLock.unlock()

        if lfd >= 0 {
            Darwin.shutdown(lfd, SHUT_RDWR)
            Darwin.close(lfd)
        }

        flowsLock.lock()
        let tList = Array(tcpFlows.values)
        let uList = Array(udpFlows.values)
        tcpFlows.removeAll()
        udpFlows.removeAll()
        flowsLock.unlock()

        tList.forEach { $0.close() }
        uList.forEach { $0.close() }
        closeBackendSockets()
    }

    private func isRunning() -> Bool {
        stateLock.lock()
        defer { stateLock.unlock() }
        return running
    }

    private func closeBackendSockets() {
        stateLock.lock()
        let tfd = backendTcpFd
        let ufd = backendUdpFd
        backendTcpFd = -1
        backendUdpFd = -1
        stateLock.unlock()

        if tfd >= 0 {
            Darwin.shutdown(tfd, SHUT_RDWR)
            Darwin.close(tfd)
        }
        if ufd >= 0 {
            Darwin.close(ufd)
        }
    }

    // MARK: - Socket Helpers

    private static func activePhysicalIfIndex() -> UInt32? {
        var ifaddr: UnsafeMutablePointer<ifaddrs>?
        guard getifaddrs(&ifaddr) == 0, let first = ifaddr else { return nil }
        defer { freeifaddrs(ifaddr) }
        var fallback: UInt32?
        var cur: UnsafeMutablePointer<ifaddrs>? = first
        while let p = cur {
            let flags = Int32(p.pointee.ifa_flags)
            let isUp = (flags & IFF_UP) != 0 && (flags & IFF_RUNNING) != 0
            let isLoopback = (flags & IFF_LOOPBACK) != 0
            if isUp && !isLoopback,
               let sa = p.pointee.ifa_addr,
               sa.pointee.sa_family == UInt8(AF_INET) {
                let name = String(cString: p.pointee.ifa_name)
                if !name.hasPrefix("utun") && !name.hasPrefix("ipsec") && !name.hasPrefix("ppp") {
                    let idx = if_nametoindex(p.pointee.ifa_name)
                    if idx != 0 {
                        if name == "en0" || name.hasPrefix("pdp_ip") {
                            return idx
                        }
                        if fallback == nil { fallback = idx }
                    }
                }
            }
            cur = p.pointee.ifa_next
        }
        return fallback
    }

    private static func bindPhysicalInterface(_ fd: Int32) {
        if var idx = activePhysicalIfIndex() {
            Darwin.setsockopt(fd, IPPROTO_IP, IP_BOUND_IF, &idx, socklen_t(MemoryLayout<UInt32>.size))
        }
    }

    private static func tuneTcp(_ fd: Int32) {
        var one: Int32 = 1
        Darwin.setsockopt(fd, IPPROTO_TCP, TCP_NODELAY, &one, socklen_t(MemoryLayout<Int32>.size))
        var tos: Int32 = 0x10
        Darwin.setsockopt(fd, IPPROTO_IP, IP_TOS, &tos, socklen_t(MemoryLayout<Int32>.size))
        var nosig: Int32 = 1
        Darwin.setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &nosig, socklen_t(MemoryLayout<Int32>.size))
    }

    private static func tuneUdp(_ fd: Int32) {
        var sz: Int32 = 1024 * 1024
        Darwin.setsockopt(fd, SOL_SOCKET, SO_SNDBUF, &sz, socklen_t(MemoryLayout<Int32>.size))
        Darwin.setsockopt(fd, SOL_SOCKET, SO_RCVBUF, &sz, socklen_t(MemoryLayout<Int32>.size))
        var tos: Int32 = 0x10
        Darwin.setsockopt(fd, IPPROTO_IP, IP_TOS, &tos, socklen_t(MemoryLayout<Int32>.size))
    }

    private static func resolveIPv4(_ host: String) -> in_addr? {
        var addr = in_addr()
        if inet_pton(AF_INET, host, &addr) == 1 {
            return addr
        }
        var hints = addrinfo()
        hints.ai_family = AF_INET
        hints.ai_socktype = SOCK_STREAM
        var res: UnsafeMutablePointer<addrinfo>?
        guard getaddrinfo(host, nil, &hints, &res) == 0, let first = res else {
            return nil
        }
        defer { freeaddrinfo(res) }
        if let sa = first.pointee.ai_addr {
            return sa.withMemoryRebound(to: sockaddr_in.self, capacity: 1) { $0.pointee.sin_addr }
        }
        return nil
    }

    private static func connectTcp(host: String, port: UInt16) -> Int32? {
        guard let ip = resolveIPv4(host) else { return nil }
        let fd = Darwin.socket(AF_INET, SOCK_STREAM, 0)
        guard fd >= 0 else { return nil }
        bindPhysicalInterface(fd)
        tuneTcp(fd)
        var sa = sockaddr_in()
        sa.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
        sa.sin_family = sa_family_t(AF_INET)
        sa.sin_port = port.bigEndian
        sa.sin_addr = ip
        let rc = withUnsafePointer(to: &sa) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.connect(fd, $0, socklen_t(MemoryLayout<sockaddr_in>.size))
            }
        }
        if rc != 0 {
            Darwin.close(fd)
            return nil
        }
        return fd
    }

    private static func readExact(_ fd: Int32, count: Int) -> [UInt8]? {
        var buf = [UInt8](repeating: 0, count: count)
        var got = 0
        while got < count {
            let n = buf.withUnsafeMutableBytes { ptr in
                Darwin.recv(fd, ptr.baseAddress!.advanced(by: got), count - got, 0)
            }
            if n <= 0 { return nil }
            got += n
        }
        return buf
    }

    private static func writeAll(_ fd: Int32, bytes: [UInt8]) -> Bool {
        var sent = 0
        while sent < bytes.count {
            let n = bytes.withUnsafeBytes { ptr in
                Darwin.send(fd, ptr.baseAddress!.advanced(by: sent), bytes.count - sent, 0)
            }
            if n <= 0 { return false }
            sent += n
        }
        return true
    }

    // MARK: - Backend Hairpin Session (0xF2)

    private func backendSessionLoop() {
        while isRunning() {
            if connectBackendSession() {
                readBackendTcpLoop()
            }
            closeBackendSockets()
            if isRunning() {
                Thread.sleep(forTimeInterval: 1.0)
            }
        }
    }

    private func connectBackendSession() -> Bool {
        guard let ip = Self.resolveIPv4(backendHost),
              let fd = Self.connectTcp(host: backendHost, port: backendPort) else {
            return false
        }

        // SOCKS5 greeting
        let greet: [UInt8] = username.isEmpty ? [0x05, 0x01, 0x00] : [0x05, 0x02, 0x00, 0x02]
        guard Self.writeAll(fd, bytes: greet),
              let gResp = Self.readExact(fd, count: 2),
              gResp[0] == 0x05 else {
            Darwin.close(fd)
            return false
        }

        if gResp[1] == 0x02 {
            let uBytes = Array(username.utf8)
            let pBytes = Array(password.utf8)
            var auth: [UInt8] = [0x01, UInt8(uBytes.count)]
            auth.append(contentsOf: uBytes)
            auth.append(UInt8(pBytes.count))
            auth.append(contentsOf: pBytes)
            guard Self.writeAll(fd, bytes: auth),
                  let aResp = Self.readExact(fd, count: 2),
                  aResp[1] == 0x00 else {
                Darwin.close(fd)
                return false
            }
        } else if gResp[1] != 0x00 {
            Darwin.close(fd)
            return false
        }

        // 0xF2 = iOS Hairpin Mutual HMAC handshake
        let clientNonce = Self.randomBytes(16)
        var req: [UInt8] = [0x05, 0xF2, 0x00, 0x01, 0, 0, 0, 0, 0, 0]
        req.append(contentsOf: clientNonce)
        guard Self.writeAll(fd, bytes: req),
              let resp = Self.readExact(fd, count: 50),
              resp[1] == 0x00 else {
            Darwin.close(fd)
            return false
        }

        let uPort = (UInt16(resp[8]) << 8) | UInt16(resp[9])
        let token = Data(resp[10..<18])
        let serverNonce = Data(resp[18..<34])
        let serverProof = Data(resp[34..<50])

        let expectedSrv = Self.hmac16(prefix: "FW_SRV:", clientNonce: clientNonce, serverNonce: serverNonce, token: token)
        guard serverProof == expectedSrv else {
            Darwin.close(fd)
            return false
        }

        let clientProof = Self.hmac16(prefix: "FW_CLI:", clientNonce: clientNonce, serverNonce: serverNonce, token: token)
        guard Self.writeAll(fd, bytes: Array(clientProof)) else {
            Darwin.close(fd)
            return false
        }

        let effectiveUdpPort = uPort > 0 ? uPort : backendPort
        let ufd = Darwin.socket(AF_INET, SOCK_DGRAM, 0)
        guard ufd >= 0 else {
            Darwin.close(fd)
            return false
        }
        Self.bindPhysicalInterface(ufd)
        Self.tuneUdp(ufd)

        var usa = sockaddr_in()
        usa.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
        usa.sin_family = sa_family_t(AF_INET)
        usa.sin_port = effectiveUdpPort.bigEndian
        usa.sin_addr = ip
        let connRc = withUnsafePointer(to: &usa) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.connect(ufd, $0, socklen_t(MemoryLayout<sockaddr_in>.size))
            }
        }
        if connRc != 0 {
            Darwin.close(ufd)
            Darwin.close(fd)
            return false
        }

        stateLock.lock()
        backendTcpFd = fd
        backendUdpFd = ufd
        backendUdpPort = effectiveUdpPort
        sessionToken = token
        backendAddrStorage = usa
        stateLock.unlock()

        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            self?.readBackendUdpLoop(ufd: ufd)
        }
        DispatchQueue.global(qos: .utility).async { [weak self] in
            while let self = self, self.isRunning() {
                Thread.sleep(forTimeInterval: 25.0)
                self.stateLock.lock()
                let same = (self.backendTcpFd == fd)
                self.stateLock.unlock()
                if !same || !self.isRunning() { break }
                self.sendBackendTcpFrame(type: 0x00, flowId: 0, dstIp4: [0, 0, 0, 0], dstPort: 0, payload: [])
            }
        }
        return true
    }

    private func sendBackendTcpFrame(type: UInt8, flowId: Int32, dstIp4: [UInt8], dstPort: UInt16, payload: [UInt8]) {
        stateLock.lock()
        let fd = backendTcpFd
        stateLock.unlock()
        guard fd >= 0 else { return }

        var frame = [UInt8](repeating: 0, count: 15 + payload.count)
        frame[0] = type
        let fidBE = UInt32(bitPattern: flowId).bigEndian
        withUnsafeBytes(of: fidBE) { frame.replaceSubrange(1..<5, with: $0) }
        for i in 0..<4 { frame[5 + i] = i < dstIp4.count ? dstIp4[i] : 0 }
        frame[9] = UInt8((dstPort >> 8) & 0xFF)
        frame[10] = UInt8(dstPort & 0xFF)
        let lenBE = UInt32(payload.count).bigEndian
        withUnsafeBytes(of: lenBE) { frame.replaceSubrange(11..<15, with: $0) }
        if !payload.isEmpty {
            frame.replaceSubrange(15..<frame.count, with: payload)
        }

        backendTcpWriteLock.lock()
        _ = Self.writeAll(fd, bytes: frame)
        backendTcpWriteLock.unlock()
    }

    private func readBackendTcpLoop() {
        stateLock.lock()
        let fd = backendTcpFd
        stateLock.unlock()
        guard fd >= 0 else { return }

        while isRunning() {
            guard let hdr = Self.readExact(fd, count: 15) else { break }
            let type = hdr[0]
            let fid = Int32(bitPattern: (UInt32(hdr[1]) << 24) | (UInt32(hdr[2]) << 16) | (UInt32(hdr[3]) << 8) | UInt32(hdr[4]))
            let plen = Int((UInt32(hdr[11]) << 24) | (UInt32(hdr[12]) << 16) | (UInt32(hdr[13]) << 8) | UInt32(hdr[14]))
            if plen > 4 * 1024 * 1024 { break }
            let payload: [UInt8]
            if plen > 0 {
                guard let p = Self.readExact(fd, count: plen) else { break }
                payload = p
            } else {
                payload = []
            }
            if type == 0x00 { continue }

            flowsLock.lock()
            let flow = tcpFlows[fid]
            flowsLock.unlock()
            guard let f = flow, !f.closed else { continue }

            if type == 0x11 {
                if !Self.writeAll(f.remoteFd, bytes: payload) {
                    f.close()
                    flowsLock.lock(); tcpFlows.removeValue(forKey: fid); flowsLock.unlock()
                }
            } else if type == 0x12 {
                if !Self.writeAll(f.singboxFd, bytes: payload) {
                    f.close()
                    flowsLock.lock(); tcpFlows.removeValue(forKey: fid); flowsLock.unlock()
                }
            } else if type == 0x13 {
                f.close()
                flowsLock.lock(); tcpFlows.removeValue(forKey: fid); flowsLock.unlock()
            }
        }
    }

    private func sendBackendUdp(dir: UInt8, flowId: Int32, dstIp4: [UInt8], dstPort: UInt16, payload: [UInt8]) {
        stateLock.lock()
        let ufd = backendUdpFd
        let tok = sessionToken
        stateLock.unlock()
        guard ufd >= 0 else { return }

        var pkt = [UInt8](repeating: 0, count: 23 + payload.count)
        pkt[0..<4] = Self.flhpMagic[0..<4]
        pkt.replaceSubrange(4..<12, with: tok)
        pkt[12] = dir
        let fidBE = UInt32(bitPattern: flowId).bigEndian
        withUnsafeBytes(of: fidBE) { pkt.replaceSubrange(13..<17, with: $0) }
        for i in 0..<4 { pkt[17 + i] = i < dstIp4.count ? dstIp4[i] : 0 }
        pkt[21] = UInt8((dstPort >> 8) & 0xFF)
        pkt[22] = UInt8(dstPort & 0xFF)
        if !payload.isEmpty {
            pkt.replaceSubrange(23..<pkt.count, with: payload)
        }

        _ = pkt.withUnsafeBytes { ptr in
            Darwin.send(ufd, ptr.baseAddress, pkt.count, 0)
        }
    }

    private func readBackendUdpLoop(ufd: Int32) {
        var buf = [UInt8](repeating: 0, count: 65535)
        while isRunning() {
            let n = buf.withUnsafeMutableBytes { ptr in
                Darwin.recv(ufd, ptr.baseAddress, 65535, 0)
            }
            if n <= 0 { break }
            if n < 15 { continue }
            if buf[0] != Self.flhpMagic[0] || buf[1] != Self.flhpMagic[1] || buf[2] != Self.flhpMagic[2] || buf[3] != Self.flhpMagic[3] {
                continue
            }
            let dir = buf[4]
            let fid = Int32(bitPattern: (UInt32(buf[5]) << 24) | (UInt32(buf[6]) << 16) | (UInt32(buf[7]) << 8) | UInt32(buf[8]))
            let dstIp4 = Array(buf[9..<13])
            let dstPort = (UInt16(buf[13]) << 8) | UInt16(buf[14])
            let payloadLen = n - 15

            flowsLock.lock()
            let flow = udpFlows[fid]
            flowsLock.unlock()
            guard let f = flow, !f.closed else { continue }

            if dir == 0x01 {
                var dst = sockaddr_in()
                dst.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
                dst.sin_family = sa_family_t(AF_INET)
                dst.sin_port = dstPort.bigEndian
                var ipBytes: UInt32 = 0
                withUnsafeMutableBytes(of: &ipBytes) { ptr in
                    ptr.copyBytes(from: dstIp4)
                }
                dst.sin_addr.s_addr = ipBytes
                _ = buf.withUnsafeBytes { ptr in
                    withUnsafePointer(to: &dst) { dPtr in
                        dPtr.withMemoryRebound(to: sockaddr.self, capacity: 1) { sa in
                            Darwin.sendto(f.gameFd, ptr.baseAddress!.advanced(by: 15), payloadLen, 0, sa, socklen_t(MemoryLayout<sockaddr_in>.size))
                        }
                    }
                }
            } else if dir == 0x02 || dir == 0x03 {
                var s5 = [UInt8](repeating: 0, count: 10 + payloadLen)
                s5[3] = 0x01
                s5.replaceSubrange(4..<8, with: dstIp4)
                s5[8] = UInt8((dstPort >> 8) & 0xFF)
                s5[9] = UInt8(dstPort & 0xFF)
                if payloadLen > 0 {
                    s5.replaceSubrange(10..<s5.count, with: buf[15..<(15 + payloadLen)])
                }
                var sbAddr = f.singboxAddr
                _ = s5.withUnsafeBytes { ptr in
                    withUnsafePointer(to: &sbAddr) { dPtr in
                        dPtr.withMemoryRebound(to: sockaddr.self, capacity: 1) { sa in
                            Darwin.sendto(f.localUdpFd, ptr.baseAddress, s5.count, 0, sa, socklen_t(MemoryLayout<sockaddr_in>.size))
                        }
                    }
                }
            }
        }
    }

    // MARK: - Local SOCKS5 Server (127.0.0.1:10809)

    private func localSocksAcceptLoop() {
        let fd = Darwin.socket(AF_INET, SOCK_STREAM, 0)
        guard fd >= 0 else { return }
        var one: Int32 = 1
        Darwin.setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &one, socklen_t(MemoryLayout<Int32>.size))

        var sa = sockaddr_in()
        sa.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
        sa.sin_family = sa_family_t(AF_INET)
        sa.sin_port = listenPort.bigEndian
        inet_pton(AF_INET, "127.0.0.1", &sa.sin_addr)

        let bindRc = withUnsafePointer(to: &sa) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.bind(fd, $0, socklen_t(MemoryLayout<sockaddr_in>.size))
            }
        }
        guard bindRc == 0, Darwin.listen(fd, 128) == 0 else {
            Darwin.close(fd)
            return
        }

        stateLock.lock()
        localListenFd = fd
        stateLock.unlock()

        while isRunning() {
            var cliAddr = sockaddr_in()
            var cliLen = socklen_t(MemoryLayout<sockaddr_in>.size)
            let clientFd = withUnsafeMutablePointer(to: &cliAddr) {
                $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                    Darwin.accept(fd, $0, &cliLen)
                }
            }
            if clientFd < 0 { break }
            Self.tuneTcp(clientFd)
            DispatchQueue.global(qos: .userInitiated).async { [weak self] in
                self?.handleLocalSocksClient(clientFd)
            }
        }
    }

    private func handleLocalSocksClient(_ clientFd: Int32) {
        guard let verN = Self.readExact(clientFd, count: 2),
              verN[0] == 0x05 else {
            Darwin.close(clientFd)
            return
        }
        let nmethods = Int(verN[1])
        guard nmethods > 0, Self.readExact(clientFd, count: nmethods) != nil,
              Self.writeAll(clientFd, bytes: [0x05, 0x00]),
              let reqHdr = Self.readExact(clientFd, count: 4) else {
            Darwin.close(clientFd)
            return
        }
        let cmd = reqHdr[1]
        let atyp = reqHdr[3]

        let dstHost: String
        switch atyp {
        case 0x01:
            guard let b = Self.readExact(clientFd, count: 4) else { Darwin.close(clientFd); return }
            dstHost = "\(b[0]).\(b[1]).\(b[2]).\(b[3])"
        case 0x03:
            guard let lb = Self.readExact(clientFd, count: 1),
                  let hb = Self.readExact(clientFd, count: Int(lb[0])),
                  let h = String(bytes: hb, encoding: .utf8) else { Darwin.close(clientFd); return }
            dstHost = h
        case 0x04:
            guard Self.readExact(clientFd, count: 16) != nil else { Darwin.close(clientFd); return }
            dstHost = "::1"
        default:
            Darwin.close(clientFd); return
        }
        guard let pb = Self.readExact(clientFd, count: 2) else { Darwin.close(clientFd); return }
        let dstPort = (UInt16(pb[0]) << 8) | UInt16(pb[1])

        if cmd == 0x01 {
            handleLocalTcpConnect(singboxFd: clientFd, dstHost: dstHost, dstPort: dstPort)
        } else if cmd == 0x03 {
            handleLocalUdpAssociate(ctrlFd: clientFd)
        } else {
            _ = Self.writeAll(clientFd, bytes: [0x05, 0x07, 0x00, 0x01, 0, 0, 0, 0, 0, 0])
            Darwin.close(clientFd)
        }
    }

    private func handleLocalTcpConnect(singboxFd: Int32, dstHost: String, dstPort: UInt16) {
        if !Self.nonGamePorts.contains(dstPort) {
            stateLock.lock()
            let hasBackend = (backendTcpFd >= 0)
            stateLock.unlock()
            if !hasBackend {
                _ = Self.writeAll(singboxFd, bytes: [0x05, 0x05, 0x00, 0x01, 0, 0, 0, 0, 0, 0])
                Darwin.close(singboxFd)
                return
            }
        }
        guard let remoteFd = Self.connectTcp(host: dstHost, port: dstPort) else {
            _ = Self.writeAll(singboxFd, bytes: [0x05, 0x05, 0x00, 0x01, 0, 0, 0, 0, 0, 0])
            Darwin.close(singboxFd)
            return
        }
        guard Self.writeAll(singboxFd, bytes: [0x05, 0x00, 0x00, 0x01, 0, 0, 0, 0, 0, 0]) else {
            Darwin.close(remoteFd)
            Darwin.close(singboxFd)
            return
        }

        var dstIp4: [UInt8] = [0, 0, 0, 0]
        if let ip = Self.resolveIPv4(dstHost) {
            var raw = ip.s_addr
            dstIp4 = withUnsafeBytes(of: &raw) { Array($0) }
        }

        flowsLock.lock()
        let fid = nextFlowId
        nextFlowId &+= 1
        let flow = TcpFlow(flowId: fid, singboxFd: singboxFd, remoteFd: remoteFd, dstIp4: dstIp4, dstPort: dstPort)
        tcpFlows[fid] = flow
        flowsLock.unlock()

        if Self.nonGamePorts.contains(dstPort) {
            DispatchQueue.global(qos: .userInitiated).async { [weak self] in
                var buf = [UInt8](repeating: 0, count: 32768)
                while let self = self, self.isRunning(), !flow.closed {
                    let n = buf.withUnsafeMutableBytes { Darwin.recv(remoteFd, $0.baseAddress, 32768, 0) }
                    if n <= 0 { break }
                    if !Self.writeAll(singboxFd, bytes: Array(buf[0..<n])) { break }
                }
                flow.close()
                self?.flowsLock.lock(); self?.tcpFlows.removeValue(forKey: fid); self?.flowsLock.unlock()
            }
            var buf = [UInt8](repeating: 0, count: 32768)
            while isRunning(), !flow.closed {
                let n = buf.withUnsafeMutableBytes { Darwin.recv(singboxFd, $0.baseAddress, 32768, 0) }
                if n <= 0 { break }
                if !Self.writeAll(remoteFd, bytes: Array(buf[0..<n])) { break }
            }
            flow.close()
            flowsLock.lock(); tcpFlows.removeValue(forKey: fid); flowsLock.unlock()
            return
        }

        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            var buf = [UInt8](repeating: 0, count: 32768)
            while let self = self, self.isRunning(), !flow.closed {
                let n = buf.withUnsafeMutableBytes { Darwin.recv(remoteFd, $0.baseAddress, 32768, 0) }
                if n <= 0 { break }
                self.sendBackendTcpFrame(type: 0x12, flowId: fid, dstIp4: dstIp4, dstPort: dstPort, payload: Array(buf[0..<n]))
            }
            flow.close()
            self?.flowsLock.lock(); self?.tcpFlows.removeValue(forKey: fid); self?.flowsLock.unlock()
            self?.sendBackendTcpFrame(type: 0x13, flowId: fid, dstIp4: dstIp4, dstPort: dstPort, payload: [])
        }

        var buf = [UInt8](repeating: 0, count: 32768)
        while isRunning(), !flow.closed {
            let n = buf.withUnsafeMutableBytes { Darwin.recv(singboxFd, $0.baseAddress, 32768, 0) }
            if n <= 0 { break }
            sendBackendTcpFrame(type: 0x11, flowId: fid, dstIp4: dstIp4, dstPort: dstPort, payload: Array(buf[0..<n]))
        }
        flow.close()
        flowsLock.lock(); tcpFlows.removeValue(forKey: fid); flowsLock.unlock()
        sendBackendTcpFrame(type: 0x13, flowId: fid, dstIp4: dstIp4, dstPort: dstPort, payload: [])
    }

    private func handleLocalUdpAssociate(ctrlFd: Int32) {
        let localUdpFd = Darwin.socket(AF_INET, SOCK_DGRAM, 0)
        guard localUdpFd >= 0 else {
            Darwin.close(ctrlFd)
            return
        }
        Self.tuneUdp(localUdpFd)

        var sa = sockaddr_in()
        sa.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
        sa.sin_family = sa_family_t(AF_INET)
        sa.sin_port = 0
        inet_pton(AF_INET, "127.0.0.1", &sa.sin_addr)
        let bRc = withUnsafePointer(to: &sa) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.bind(localUdpFd, $0, socklen_t(MemoryLayout<sockaddr_in>.size))
            }
        }
        var boundAddr = sockaddr_in()
        var boundLen = socklen_t(MemoryLayout<sockaddr_in>.size)
        let gRc = withUnsafeMutablePointer(to: &boundAddr) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.getsockname(localUdpFd, $0, &boundLen)
            }
        }
        guard bRc == 0, gRc == 0 else {
            Darwin.close(localUdpFd)
            Darwin.close(ctrlFd)
            return
        }
        let lPort = UInt16(bigEndian: boundAddr.sin_port)
        let replyBytes: [UInt8] = [
            0x05, 0x00, 0x00, 0x01,
            127, 0, 0, 1,
            UInt8((lPort >> 8) & 0xFF),
            UInt8(lPort & 0xFF),
        ]
        guard Self.writeAll(ctrlFd, bytes: replyBytes) else {
            Darwin.close(localUdpFd)
            Darwin.close(ctrlFd)
            return
        }

        var assocByKey: [String: UdpFlow] = [:]
        let assocLock = NSLock()

        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            var buf = [UInt8](repeating: 0, count: 65535)
            while let self = self, self.isRunning() {
                var sbAddr = sockaddr_in()
                var sbLen = socklen_t(MemoryLayout<sockaddr_in>.size)
                let n = buf.withUnsafeMutableBytes { ptr in
                    withUnsafeMutablePointer(to: &sbAddr) { aPtr in
                        aPtr.withMemoryRebound(to: sockaddr.self, capacity: 1) { saPtr in
                            Darwin.recvfrom(localUdpFd, ptr.baseAddress, 65535, 0, saPtr, &sbLen)
                        }
                    }
                }
                if n <= 0 { break }
                if n < 10 { continue }
                let atyp = buf[3]
                var off = 4
                let dstIp4: [UInt8]
                if atyp == 0x01 {
                    if n < 10 { continue }
                    dstIp4 = Array(buf[4..<8])
                    off = 8
                } else if atyp == 0x03 {
                    let dlen = Int(buf[4])
                    if n < 7 + dlen { continue }
                    let host = String(bytes: buf[5..<(5 + dlen)], encoding: .utf8) ?? ""
                    if let ip = Self.resolveIPv4(host) {
                        var raw = ip.s_addr
                        dstIp4 = withUnsafeBytes(of: &raw) { Array($0) }
                    } else {
                        dstIp4 = [0, 0, 0, 0]
                    }
                    off = 5 + dlen
                } else {
                    continue
                }
                let dstPort = (UInt16(buf[off]) << 8) | UInt16(buf[off + 1])
                let payloadOff = off + 2
                let payload = Array(buf[payloadOff..<n])
                let key = "\(dstIp4[0]).\(dstIp4[1]).\(dstIp4[2]).\(dstIp4[3]):\(dstPort):\(lPort)"

                assocLock.lock()
                var flow = assocByKey[key]
                if flow == nil || flow!.closed {
                    let gFd = Darwin.socket(AF_INET, SOCK_DGRAM, 0)
                    if gFd >= 0 {
                        Self.bindPhysicalInterface(gFd)
                        Self.tuneUdp(gFd)
                        self.flowsLock.lock()
                        let fid = self.nextFlowId
                        self.nextFlowId &+= 1
                        let nf = UdpFlow(flowId: fid, dstIp4: dstIp4, dstPort: dstPort, gameFd: gFd, localUdpFd: localUdpFd, singboxAddr: sbAddr)
                        self.udpFlows[fid] = nf
                        self.flowsLock.unlock()
                        assocByKey[key] = nf
                        flow = nf

                        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
                            var rBuf = [UInt8](repeating: 0, count: 65535)
                            while let self = self, self.isRunning(), !nf.closed {
                                let rn = rBuf.withUnsafeMutableBytes { Darwin.recv(gFd, $0.baseAddress, 65535, 0) }
                                if rn <= 0 { break }
                                if Self.nonGamePorts.contains(dstPort) {
                                    var s5 = [UInt8](repeating: 0, count: 10 + rn)
                                    s5[3] = 0x01
                                    s5.replaceSubrange(4..<8, with: dstIp4)
                                    s5[8] = UInt8((dstPort >> 8) & 0xFF)
                                    s5[9] = UInt8(dstPort & 0xFF)
                                    s5.replaceSubrange(10..<s5.count, with: rBuf[0..<rn])
                                    var targetSb = nf.singboxAddr
                                    _ = s5.withUnsafeBytes { ptr in
                                        withUnsafePointer(to: &targetSb) { aPtr in
                                            aPtr.withMemoryRebound(to: sockaddr.self, capacity: 1) { saPtr in
                                                Darwin.sendto(localUdpFd, ptr.baseAddress, s5.count, 0, saPtr, socklen_t(MemoryLayout<sockaddr_in>.size))
                                            }
                                        }
                                    }
                                } else {
                                    self.sendBackendUdp(dir: 0x02, flowId: fid, dstIp4: dstIp4, dstPort: dstPort, payload: Array(rBuf[0..<rn]))
                                }
                            }
                        }
                    }
                } else {
                    flow?.singboxAddr = sbAddr
                }
                assocLock.unlock()

                guard let activeFlow = flow else { continue }
                if Self.nonGamePorts.contains(dstPort) {
                    var dst = sockaddr_in()
                    dst.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
                    dst.sin_family = sa_family_t(AF_INET)
                    dst.sin_port = dstPort.bigEndian
                    var ipBytes: UInt32 = 0
                    withUnsafeMutableBytes(of: &ipBytes) { $0.copyBytes(from: dstIp4) }
                    dst.sin_addr.s_addr = ipBytes
                    _ = payload.withUnsafeBytes { ptr in
                        withUnsafePointer(to: &dst) { aPtr in
                            aPtr.withMemoryRebound(to: sockaddr.self, capacity: 1) { saPtr in
                                Darwin.sendto(activeFlow.gameFd, ptr.baseAddress, payload.count, 0, saPtr, socklen_t(MemoryLayout<sockaddr_in>.size))
                            }
                        }
                    }
                } else {
                    sendBackendUdp(dir: 0x01, flowId: activeFlow.flowId, dstIp4: dstIp4, dstPort: dstPort, payload: payload)
                }
            }
        }

        var tmp = [UInt8](repeating: 0, count: 64)
        while isRunning() {
            let n = tmp.withUnsafeMutableBytes { Darwin.recv(ctrlFd, $0.baseAddress, 64, 0) }
            if n <= 0 { break }
        }
        Darwin.close(localUdpFd)
        Darwin.close(ctrlFd)

        assocLock.lock()
        let closedFlows = Array(assocByKey.values)
        assocByKey.removeAll()
        assocLock.unlock()

        flowsLock.lock()
        for f in closedFlows {
            f.close()
            udpFlows.removeValue(forKey: f.flowId)
        }
        flowsLock.unlock()
    }
}
