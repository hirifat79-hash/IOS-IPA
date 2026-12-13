package com.hiddify.hiddify.bg

import android.content.pm.PackageManager
import android.net.VpnService
import android.os.Build
import android.util.Base64
import android.util.Log
import com.google.gson.Gson
import com.google.gson.GsonBuilder
import com.google.gson.JsonArray
import com.google.gson.JsonObject
import com.google.gson.JsonParser
import java.io.BufferedInputStream
import java.io.DataInputStream
import java.io.File
import java.io.OutputStream
import java.net.DatagramPacket
import java.net.DatagramSocket
import java.net.Inet4Address
import java.net.InetAddress
import java.net.InetSocketAddress
import java.net.ServerSocket
import java.net.Socket
import java.net.SocketAddress
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.security.MessageDigest
import java.security.SecureRandom
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicInteger
import javax.crypto.Mac
import javax.crypto.spec.SecretKeySpec
import kotlin.concurrent.thread

/**
 * Local SOCKS5 -> Backend Hairpin Modify-Only Bridge.
 *
 * Packet flow:
 *   Game -> TUN -> sing-box -> 127.0.0.1:10809 (HairpinBridge)
 *     -> Backend VPS (FLHP UDP / 0xF1 TCP: modify/sniff only, no upstream)
 *     -> HairpinBridge (VpnService.protect() local socket) -> Game Server (sees phone IP)
 *   Game Server -> HairpinBridge (protected socket)
 *     -> Backend VPS (S2C modify/inject)
 *     -> HairpinBridge -> sing-box -> TUN -> Game
 */
class HairpinBridge(
    private val vpnService: VpnService,
    private val backendHost: String,
    private val backendPort: Int,
    private val username: String,
    private val password: String,
    private val localPort: Int = LOCAL_PORT,
) {
    companion object {
        private const val TAG = "A/HairpinBridge"
        const val LOCAL_PORT = 10809
        private val FLHP_MAGIC = byteArrayOf(0x46, 0x4C, 0x48, 0x50) // "FLHP"
        private val HANDSHAKE_SECRET = "FW_X64_9F3A7C2E1B8D4056A1C9E7B2D".toByteArray(Charsets.UTF_8)
        private val NON_GAME_PORTS = setOf(53, 80, 443, 3478, 5228, 8080, 8443)

        private fun tuneUdpSocket(s: DatagramSocket) {
            runCatching { s.sendBufferSize = 1024 * 1024 }
            runCatching { s.receiveBufferSize = 1024 * 1024 }
            runCatching { s.trafficClass = 0x10 }
        }

        private fun hmac16(prefix: String, appIdentity: String, clientNonce: ByteArray, serverNonce: ByteArray, token: ByteArray): ByteArray {
            val mac = Mac.getInstance("HmacSHA256")
            mac.init(SecretKeySpec(HANDSHAKE_SECRET, "HmacSHA256"))
            mac.update(prefix.toByteArray(Charsets.UTF_8))
            mac.update(appIdentity.toByteArray(Charsets.UTF_8))
            mac.update(clientNonce)
            mac.update(serverNonce)
            mac.update(token)
            return mac.doFinal().copyOfRange(0, 16)
        }

        @Suppress("DEPRECATION")
        fun getAppIdentity(vpnService: VpnService): String {
            val pm = vpnService.packageManager
            val pkgName = vpnService.packageName
            val certBytes = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                val pi = pm.getPackageInfo(pkgName, PackageManager.GET_SIGNING_CERTIFICATES)
                pi.signingInfo?.apkContentsSigners?.firstOrNull()?.toByteArray()
            } else {
                val pi = pm.getPackageInfo(pkgName, PackageManager.GET_SIGNATURES)
                pi.signatures?.firstOrNull()?.toByteArray()
            } ?: ByteArray(0)
            val sha256 = MessageDigest.getInstance("SHA-256").digest(certBytes).joinToString("") { "%02x".format(it) }
            return "$sha256:$pkgName"
        }

        data class BackendTarget(
            val host: String,
            val port: Int,
            val username: String,
            val password: String,
        )

        /**
         * Inspects [configPath] (preserving a `.falcon_orig` snapshot on first run),
         * extracts the remote backend server credentials, and rewrites [configPath]
         * so sing-box routes all traffic (no filtering) through 127.0.0.1:10809.
         */
        fun prepareConfigAndExtractTarget(configPath: String): BackendTarget? {
            val file = File(configPath)
            if (!file.exists()) return null

            val origFile = File("$configPath.falcon_orig")
            val currentText = file.readText(Charsets.UTF_8)
            val sourceText = if (currentText.contains("127.0.0.1:$LOCAL_PORT") ||
                currentText.contains("\"server_port\":$LOCAL_PORT") ||
                currentText.contains("\"server_port\": $LOCAL_PORT")
            ) {
                if (origFile.exists()) origFile.readText(Charsets.UTF_8) else return null
            } else {
                origFile.writeText(currentText, Charsets.UTF_8)
                currentText
            }

            val trimmed = sourceText.trim()
            if (trimmed.startsWith("{")) {
                return extractAndRewriteSingboxJson(trimmed, file)
            }
            return extractAndRewriteUriList(sourceText, file)
        }

        private fun extractAndRewriteSingboxJson(jsonText: String, outFile: File): BackendTarget? {
            val root = runCatching { JsonParser.parseString(jsonText).asJsonObject }.getOrNull() ?: return null
            val outbounds = root.getAsJsonArray("outbounds") ?: return null

            var target: BackendTarget? = null
            var targetTag = "proxy"

            for (el in outbounds) {
                if (!el.isJsonObject) continue
                val ob = el.asJsonObject
                val type = ob.get("type")?.asString?.lowercase() ?: continue
                if (type == "socks" || type == "hysteria2" || type == "http") {
                    val srv = ob.get("server")?.asString ?: continue
                    if (srv == "127.0.0.1" || srv == "::1") continue
                    val port = ob.get("server_port")?.asInt ?: 1080
                    val user = ob.get("username")?.asString ?: ob.get("password")?.asString ?: ""
                    val pass = ob.get("password")?.asString ?: user
                    targetTag = ob.get("tag")?.asString ?: "proxy"
                    target = BackendTarget(srv, if (type == "socks") port else 1080, user, pass)

                    // Rewrite this outbound to point to local HairpinBridge SOCKS5
                    ob.addProperty("type", "socks")
                    ob.addProperty("server", "127.0.0.1")
                    ob.addProperty("server_port", LOCAL_PORT)
                    ob.remove("username")
                    ob.remove("password")
                    ob.remove("tls")
                    ob.remove("up_mbps")
                    ob.remove("down_mbps")
                    ob.remove("obfs")
                    ob.addProperty("version", "5")
                    break
                }
            }

            if (target == null) return null

            // Remove any bypass/filter rules so ALL traffic goes through HairpinBridge
            val route = root.getAsJsonObject("route") ?: JsonObject().also { root.add("route", it) }
            route.addProperty("final", targetTag)
            val oldRules = route.getAsJsonArray("rules")
            if (oldRules != null) {
                val kept = JsonArray()
                for (r in oldRules) {
                    if (!r.isJsonObject) continue
                    val rObj = r.asJsonObject
                    val action = rObj.get("action")?.asString ?: ""
                    val protocol = rObj.get("protocol")?.asString ?: ""
                    // Keep only DNS hijack so DNS queries enter sing-box cleanly
                    if (action == "hijack-dns" || protocol == "dns") {
                        if (rObj.get("outbound")?.asString == "direct") {
                            rObj.addProperty("outbound", targetTag)
                        }
                        kept.add(rObj)
                    }
                }
                route.add("rules", kept)
            }

            val dns = root.getAsJsonObject("dns")
            if (dns != null) {
                val servers = dns.getAsJsonArray("servers")
                if (servers != null) {
                    for (s in servers) {
                        if (s.isJsonObject) {
                            val sObj = s.asJsonObject
                            if (sObj.get("detour")?.asString == "direct") {
                                sObj.addProperty("detour", targetTag)
                            }
                        }
                    }
                }
            }

            val gson: Gson = GsonBuilder().setPrettyPrinting().create()
            outFile.writeText(gson.toJson(root), Charsets.UTF_8)
            return target
        }

        private fun extractAndRewriteUriList(text: String, outFile: File): BackendTarget? {
            val lines = text.lines()
            var target: BackendTarget? = null
            val rewritten = ArrayList<String>(lines.size)

            for (line in lines) {
                val t = line.trim()
                if (target == null && t.startsWith("socks://", ignoreCase = true)) {
                    val parsed = parseSocksUri(t)
                    if (parsed != null) {
                        target = parsed
                        rewritten.add("socks://127.0.0.1:$LOCAL_PORT#Falcon%20Wire")
                        continue
                    }
                }
                rewritten.add(line)
            }
            if (target == null) return null
            outFile.writeText(rewritten.joinToString("\n"), Charsets.UTF_8)
            return target
        }

        private fun parseSocksUri(uri: String): BackendTarget? {
            return runCatching {
                val noScheme = uri.substringAfter("://")
                val beforeFrag = noScheme.substringBefore("#")
                val atIdx = beforeFrag.lastIndexOf('@')
                val hostPort = if (atIdx >= 0) beforeFrag.substring(atIdx + 1) else beforeFrag
                val authPart = if (atIdx >= 0) beforeFrag.substring(0, atIdx) else ""
                val host = hostPort.substringBefore(":")
                val port = hostPort.substringAfter(":", "1080").toIntOrNull() ?: 1080
                var user = ""
                var pass = ""
                if (authPart.isNotEmpty()) {
                    val decoded = if (authPart.contains(":")) authPart else String(Base64.decode(authPart, Base64.DEFAULT), Charsets.UTF_8)
                    user = decoded.substringBefore(":")
                    pass = decoded.substringAfter(":", user)
                }
                BackendTarget(host, port, user, pass)
            }.getOrNull()
        }
    }

    private val running = AtomicBoolean(false)
    private val nextFlowId = AtomicInteger(1)

    @Volatile private var localServer: ServerSocket? = null
    @Volatile private var backendTcp: Socket? = null
    @Volatile private var backendTcpOut: OutputStream? = null
    @Volatile private var backendUdp: DatagramSocket? = null
    @Volatile private var backendUdpPort: Int = backendPort
    @Volatile private var backendAddr: InetAddress? = null
    @Volatile private var sessionToken: ByteArray = ByteArray(8)
    private val backendTcpLock = Any()

    private class TcpFlow(
        val flowId: Int,
        val singboxSock: Socket,
        val remoteSock: Socket,
        val dstIpBytes: ByteArray,
        val dstPort: Int,
    ) {
        @Volatile var closed = false
        fun close() {
            if (closed) return
            closed = true
            runCatching { singboxSock.close() }
            runCatching { remoteSock.close() }
        }
    }

    private class UdpFlow(
        val flowId: Int,
        val dstIpBytes: ByteArray,
        val dstPort: Int,
        val gameSock: DatagramSocket,
        val localUdpSock: DatagramSocket,
        @Volatile var singboxAddr: SocketAddress,
    ) {
        @Volatile var closed = false
        fun close() {
            if (closed) return
            closed = true
            runCatching { gameSock.close() }
        }
    }

    private val tcpFlows = ConcurrentHashMap<Int, TcpFlow>()
    private val udpFlows = ConcurrentHashMap<Int, UdpFlow>()
    private val udpFlowByKey = ConcurrentHashMap<String, UdpFlow>()

    fun start() {
        if (!running.compareAndSet(false, true)) return
        Log.i(TAG, "Starting HairpinBridge 127.0.0.1:$localPort -> $backendHost:$backendPort")

        // Connect to backend hairpin session on background thread
        thread(isDaemon = true, name = "HairpinBackendMgr") {
            while (running.get()) {
                try {
                    connectBackendSession()
                    readBackendTcpLoop()
                } catch (e: Exception) {
                    if (running.get()) {
                        Log.w(TAG, "Backend hairpin session disconnected, reconnecting: ${e.message}")
                    }
                } finally {
                    closeBackendSockets()
                }
                if (running.get()) {
                    runCatching { Thread.sleep(1000) }
                }
            }
        }

        // Start local SOCKS5 server for sing-box
        thread(isDaemon = true, name = "HairpinSocksAccept") {
            try {
                val srv = ServerSocket(localPort, 128, InetAddress.getByName("127.0.0.1"))
                localServer = srv
                while (running.get()) {
                    val client = srv.accept()
                    thread(isDaemon = true, name = "HairpinClient") {
                        handleLocalSocksClient(client)
                    }
                }
            } catch (e: Exception) {
                if (running.get()) Log.e(TAG, "Local SOCKS5 accept error", e)
            }
        }
    }

    fun stop() {
        if (!running.compareAndSet(true, false)) return
        Log.i(TAG, "Stopping HairpinBridge")
        runCatching { localServer?.close() }
        localServer = null
        for (f in tcpFlows.values) f.close()
        tcpFlows.clear()
        for (f in udpFlows.values) f.close()
        udpFlows.clear()
        udpFlowByKey.clear()
        closeBackendSockets()
    }

    private fun closeBackendSockets() {
        runCatching { backendTcp?.close() }
        runCatching { backendUdp?.close() }
        backendTcp = null
        backendTcpOut = null
        backendUdp = null
    }

    private fun connectBackendSession() {
        val addr = InetAddress.getByName(backendHost)
        backendAddr = addr

        val sock = Socket()
        vpnService.protect(sock)
        sock.tcpNoDelay = true
        sock.soTimeout = 0
        sock.connect(InetSocketAddress(addr, backendPort), 10000)

        val out = sock.getOutputStream()
        val inp = DataInputStream(BufferedInputStream(sock.getInputStream()))

        // SOCKS5 Greeting
        if (username.isNotEmpty()) {
            out.write(byteArrayOf(0x05, 0x02, 0x00, 0x02))
        } else {
            out.write(byteArrayOf(0x05, 0x01, 0x00))
        }
        out.flush()

        val greet = ByteArray(2)
        inp.readFully(greet)
        if (greet[0] != 0x05.toByte()) throw IllegalStateException("Bad SOCKS5 ver")

        if (greet[1] == 0x02.toByte()) {
            val uBytes = username.toByteArray(Charsets.UTF_8)
            val pBytes = password.toByteArray(Charsets.UTF_8)
            val authBuf = ByteArray(3 + uBytes.size + pBytes.size)
            authBuf[0] = 0x01
            authBuf[1] = uBytes.size.toByte()
            System.arraycopy(uBytes, 0, authBuf, 2, uBytes.size)
            authBuf[2 + uBytes.size] = pBytes.size.toByte()
            System.arraycopy(pBytes, 0, authBuf, 3 + uBytes.size, pBytes.size)
            out.write(authBuf)
            out.flush()
            val authResp = ByteArray(2)
            inp.readFully(authResp)
            if (authResp[1] != 0x00.toByte()) throw IllegalStateException("Backend auth failed")
        } else if (greet[1] != 0x00.toByte()) {
            throw IllegalStateException("Unsupported SOCKS5 auth method")
        }

        // Send CMD = 0xF1 (HAIRPIN_SESSION) + 16B client_nonce
        val clientNonce = ByteArray(16).also { SecureRandom().nextBytes(it) }
        out.write(byteArrayOf(0x05, 0xF1.toByte(), 0x00, 0x01, 0, 0, 0, 0, 0, 0))
        out.write(clientNonce)
        out.flush()

        val resp = ByteArray(50)
        inp.readFully(resp)
        if (resp[0] != 0x05.toByte() || resp[1] != 0x00.toByte()) {
            throw IllegalStateException("Hairpin handshake rejected: ${resp[1]}")
        }
        val uPort = ((resp[8].toInt() and 0xFF) shl 8) or (resp[9].toInt() and 0xFF)
        val token = resp.copyOfRange(10, 18)
        val serverNonce = resp.copyOfRange(18, 34)
        val serverProof = resp.copyOfRange(34, 50)

        val appIdentity = getAppIdentity(vpnService)
        val expectedSrvProof = hmac16("FW_SRV:", appIdentity, clientNonce, serverNonce, token)
        if (!MessageDigest.isEqual(serverProof, expectedSrvProof)) {
            sock.close()
            throw SecurityException("Unauthorized backend server or tampered APK")
        }

        val clientProof = hmac16("FW_CLI:", appIdentity, clientNonce, serverNonce, token)
        out.write(clientProof)
        out.flush()

        backendUdpPort = if (uPort > 0) uPort else backendPort
        sessionToken = token

        val uSock = DatagramSocket()
        vpnService.protect(uSock)
        tuneUdpSocket(uSock)
        uSock.connect(InetSocketAddress(addr, backendUdpPort))

        backendTcp = sock
        backendTcpOut = out
        backendUdp = uSock

        Log.i(TAG, "Hairpin session established (udpPort=$backendUdpPort)")

        // Start UDP reader from backend
        thread(isDaemon = true, name = "HairpinBackendUdpRx") {
            readBackendUdpLoop(uSock)
        }

        // Start TCP keepalive
        thread(isDaemon = true, name = "HairpinKeepalive") {
            while (running.get() && backendTcp === sock && !sock.isClosed) {
                runCatching { Thread.sleep(25000) }
                if (!running.get() || backendTcp !== sock) break
                sendBackendTcpFrame(0x00, 0, ByteArray(4), 0, ByteArray(0))
            }
        }
    }

    private fun sendBackendTcpFrame(type: Int, flowId: Int, dstIp4: ByteArray, dstPort: Int, payload: ByteArray) {
        val out = backendTcpOut ?: return
        val hdr = ByteBuffer.allocate(15).order(ByteOrder.BIG_ENDIAN)
        hdr.put(type.toByte())
        hdr.putInt(flowId)
        hdr.put(dstIp4, 0, 4)
        hdr.putShort(dstPort.toShort())
        hdr.putInt(payload.size)
        val hdrBytes = hdr.array()
        synchronized(backendTcpLock) {
            runCatching {
                out.write(hdrBytes)
                if (payload.isNotEmpty()) out.write(payload)
                out.flush()
            }
        }
    }

    private fun readBackendTcpLoop() {
        val sock = backendTcp ?: return
        val inp = DataInputStream(BufferedInputStream(sock.getInputStream()))
        val hdr = ByteArray(15)
        while (running.get() && !sock.isClosed) {
            inp.readFully(hdr)
            val bb = ByteBuffer.wrap(hdr).order(ByteOrder.BIG_ENDIAN)
            val ftype = bb.get().toInt() and 0xFF
            val flowId = bb.int
            bb.get(ByteArray(4)) // dstIp4
            bb.short // dstPort
            val plen = bb.int
            if (plen < 0 || plen > 4 * 1024 * 1024) break
            val payload = ByteArray(plen)
            if (plen > 0) inp.readFully(payload)

            val flow = tcpFlows[flowId] ?: continue
            if (flow.closed) continue
            try {
                if (ftype == 0x11) {
                    val os = flow.remoteSock.getOutputStream()
                    os.write(payload)
                    os.flush()
                } else if (ftype == 0x12) {
                    val os = flow.singboxSock.getOutputStream()
                    os.write(payload)
                    os.flush()
                }
            } catch (_: Exception) {
                flow.close()
                tcpFlows.remove(flowId)
            }
        }
    }

    private fun sendBackendUdp(direction: Int, flowId: Int, dstIp4: ByteArray, dstPort: Int, payload: ByteArray) {
        val uSock = backendUdp ?: return
        val pkt = ByteArray(23 + payload.size)
        System.arraycopy(FLHP_MAGIC, 0, pkt, 0, 4)
        System.arraycopy(sessionToken, 0, pkt, 4, 8)
        pkt[12] = direction.toByte()
        ByteBuffer.wrap(pkt, 13, 10).order(ByteOrder.BIG_ENDIAN).apply {
            putInt(flowId)
            put(dstIp4, 0, 4)
            putShort(dstPort.toShort())
        }
        System.arraycopy(payload, 0, pkt, 23, payload.size)
        runCatching { uSock.send(DatagramPacket(pkt, pkt.size)) }
    }

    private fun readBackendUdpLoop(uSock: DatagramSocket) {
        val buf = ByteArray(65535)
        val pkt = DatagramPacket(buf, buf.size)
        while (running.get() && !uSock.isClosed) {
            try {
                uSock.receive(pkt)
                val len = pkt.length
                if (len < 15) continue
                if (buf[0] != FLHP_MAGIC[0] || buf[1] != FLHP_MAGIC[1] || buf[2] != FLHP_MAGIC[2] || buf[3] != FLHP_MAGIC[3]) {
                    continue
                }
                val dir = buf[4].toInt() and 0xFF
                val bb = ByteBuffer.wrap(buf, 5, 10).order(ByteOrder.BIG_ENDIAN)
                val flowId = bb.int
                val dstIp4 = ByteArray(4)
                bb.get(dstIp4)
                val dstPort = bb.short.toInt() and 0xFFFF
                val payloadLen = len - 15
                val flow = udpFlows[flowId] ?: continue
                if (flow.closed) continue

                if (dir == 0x01) {
                    // Modified C2S -> send from phone's own protected socket to real Game Server
                    val dstAddr = InetAddress.getByAddress(dstIp4)
                    val outPkt = DatagramPacket(buf, 15, payloadLen, dstAddr, dstPort)
                    flow.gameSock.send(outPkt)
                } else if (dir == 0x02 || dir == 0x03) {
                    // Modified or injected S2C -> wrap in SOCKS5 UDP and send back to sing-box
                    val s5 = ByteArray(10 + payloadLen)
                    s5[3] = 0x01
                    System.arraycopy(dstIp4, 0, s5, 4, 4)
                    s5[8] = ((dstPort ushr 8) and 0xFF).toByte()
                    s5[9] = (dstPort and 0xFF).toByte()
                    System.arraycopy(buf, 15, s5, 10, payloadLen)
                    flow.localUdpSock.send(DatagramPacket(s5, s5.size, flow.singboxAddr))
                }
            } catch (_: Exception) {
                if (uSock.isClosed || !running.get()) break
            }
        }
    }

    private fun handleLocalSocksClient(client: Socket) {
        try {
            client.tcpNoDelay = true
            val inp = DataInputStream(BufferedInputStream(client.getInputStream()))
            val out = client.getOutputStream()

            val ver = inp.readUnsignedByte()
            if (ver != 5) {
                client.close()
                return
            }
            val nmethods = inp.readUnsignedByte()
            val methods = ByteArray(nmethods)
            inp.readFully(methods)
            out.write(byteArrayOf(0x05, 0x00))
            out.flush()

            val reqHdr = ByteArray(4)
            inp.readFully(reqHdr)
            val cmd = reqHdr[1].toInt() and 0xFF
            val atyp = reqHdr[3].toInt() and 0xFF

            val (dstHost, dstPort) = readSocksAddr(inp, atyp) ?: run {
                client.close()
                return
            }

            if (cmd == 0x01) {
                handleLocalTcpConnect(client, inp, out, dstHost, dstPort)
            } else if (cmd == 0x03) {
                handleLocalUdpAssociate(client, inp, out)
            } else {
                out.write(byteArrayOf(0x05, 0x07, 0x00, 0x01, 0, 0, 0, 0, 0, 0))
                out.flush()
                client.close()
            }
        } catch (_: Exception) {
            runCatching { client.close() }
        }
    }

    private fun readSocksAddr(inp: DataInputStream, atyp: Int): Pair<String, Int>? {
        val host = when (atyp) {
            0x01 -> {
                val b = ByteArray(4)
                inp.readFully(b)
                InetAddress.getByAddress(b).hostAddress ?: return null
            }
            0x03 -> {
                val len = inp.readUnsignedByte()
                val b = ByteArray(len)
                inp.readFully(b)
                String(b, Charsets.UTF_8)
            }
            0x04 -> {
                val b = ByteArray(16)
                inp.readFully(b)
                InetAddress.getByAddress(b).hostAddress ?: return null
            }
            else -> return null
        }
        val port = inp.readUnsignedShort()
        return host to port
    }

    private fun resolveIpv4Bytes(host: String): ByteArray {
        return runCatching {
            val addr = InetAddress.getByName(host)
            if (addr is Inet4Address) addr.address else ByteArray(4)
        }.getOrDefault(ByteArray(4))
    }

    private fun handleLocalTcpConnect(
        singboxSock: Socket,
        singboxIn: DataInputStream,
        singboxOut: OutputStream,
        dstHost: String,
        dstPort: Int,
    ) {
        val remoteSock = Socket()
        try {
            vpnService.protect(remoteSock)
            remoteSock.tcpNoDelay = true
            runCatching { remoteSock.trafficClass = 0x10 }
            val resolved = InetAddress.getByName(dstHost)
            remoteSock.connect(InetSocketAddress(resolved, dstPort), 12000)
        } catch (_: Exception) {
            runCatching {
                singboxOut.write(byteArrayOf(0x05, 0x05, 0x00, 0x01, 0, 0, 0, 0, 0, 0))
                singboxOut.flush()
            }
            runCatching { remoteSock.close() }
            runCatching { singboxSock.close() }
            return
        }

        singboxOut.write(byteArrayOf(0x05, 0x00, 0x00, 0x01, 0, 0, 0, 0, 0, 0))
        singboxOut.flush()

        val dstIp4 = resolveIpv4Bytes(dstHost)
        val flowId = nextFlowId.incrementAndGet()
        val flow = TcpFlow(flowId, singboxSock, remoteSock, dstIp4, dstPort)
        tcpFlows[flowId] = flow

        if (dstPort in NON_GAME_PORTS) {
            val tDirect = thread(isDaemon = true, name = "HairpinDirectTcpC2S-$flowId") {
                val buf = ByteArray(32768)
                try {
                    val rOut = remoteSock.getOutputStream()
                    while (running.get() && !flow.closed) {
                        val n = singboxIn.read(buf)
                        if (n <= 0) break
                        rOut.write(buf, 0, n)
                        rOut.flush()
                    }
                } catch (_: Exception) {
                } finally {
                    flow.close()
                    tcpFlows.remove(flowId)
                }
            }
            thread(isDaemon = true, name = "HairpinDirectTcpS2C-$flowId") {
                val buf = ByteArray(32768)
                try {
                    val rIn = remoteSock.getInputStream()
                    while (running.get() && !flow.closed) {
                        val n = rIn.read(buf)
                        if (n <= 0) break
                        singboxOut.write(buf, 0, n)
                        singboxOut.flush()
                    }
                } catch (_: Exception) {
                } finally {
                    flow.close()
                    tcpFlows.remove(flowId)
                }
            }
            runCatching { tDirect.join() }
            return
        }

        // C2S: singbox -> backend (0x11) -> backend echoes -> remoteSock
        val t1 = thread(isDaemon = true, name = "HairpinTcpC2S-$flowId") {
            val buf = ByteArray(32768)
            try {
                while (running.get() && !flow.closed) {
                    val n = singboxIn.read(buf)
                    if (n <= 0) break
                    val chunk = buf.copyOfRange(0, n)
                    if (backendTcpOut != null) {
                        sendBackendTcpFrame(0x11, flowId, dstIp4, dstPort, chunk)
                    } else {
                        break
                    }
                }
            } catch (_: Exception) {
            } finally {
                flow.close()
                tcpFlows.remove(flowId)
                sendBackendTcpFrame(0x13, flowId, dstIp4, dstPort, ByteArray(0))
            }
        }

        // S2C: remoteSock -> backend (0x12) -> backend echoes -> singboxSock
        thread(isDaemon = true, name = "HairpinTcpS2C-$flowId") {
            val buf = ByteArray(32768)
            try {
                val rIn = remoteSock.getInputStream()
                while (running.get() && !flow.closed) {
                    val n = rIn.read(buf)
                    if (n <= 0) break
                    val chunk = buf.copyOfRange(0, n)
                    if (backendTcpOut != null) {
                        sendBackendTcpFrame(0x12, flowId, dstIp4, dstPort, chunk)
                    } else {
                        break
                    }
                }
            } catch (_: Exception) {
            } finally {
                flow.close()
                tcpFlows.remove(flowId)
                sendBackendTcpFrame(0x13, flowId, dstIp4, dstPort, ByteArray(0))
            }
        }
        runCatching { t1.join() }
    }

    private fun handleLocalUdpAssociate(
        ctrlSock: Socket,
        ctrlIn: DataInputStream,
        ctrlOut: OutputStream,
    ) {
        val localUdpSock = DatagramSocket(0, InetAddress.getByName("127.0.0.1"))
        tuneUdpSocket(localUdpSock)
        val lPort = localUdpSock.localPort
        ctrlOut.write(
            byteArrayOf(
                0x05, 0x00, 0x00, 0x01,
                127, 0, 0, 1,
                ((lPort ushr 8) and 0xFF).toByte(),
                (lPort and 0xFF).toByte(),
            )
        )
        ctrlOut.flush()

        val assocFlows = ArrayList<UdpFlow>()
        val udpThread = thread(isDaemon = true, name = "HairpinUdpAssoc-$lPort") {
            val buf = ByteArray(65535)
            val pkt = DatagramPacket(buf, buf.size)
            while (running.get() && !localUdpSock.isClosed) {
                try {
                    localUdpSock.receive(pkt)
                    val len = pkt.length
                    if (len < 10) continue
                    val atyp = buf[3].toInt() and 0xFF
                    var off = 4
                    val dstIp4: ByteArray
                    if (atyp == 0x01) {
                        if (len < 10) continue
                        dstIp4 = buf.copyOfRange(4, 8)
                        off = 8
                    } else if (atyp == 0x03) {
                        val dlen = buf[4].toInt() and 0xFF
                        if (len < 7 + dlen) continue
                        val host = String(buf, 5, dlen, Charsets.UTF_8)
                        dstIp4 = resolveIpv4Bytes(host)
                        off = 5 + dlen
                    } else {
                        continue
                    }
                    val dstPort = ((buf[off].toInt() and 0xFF) shl 8) or (buf[off + 1].toInt() and 0xFF)
                    val payloadOff = off + 2
                    val payloadLen = len - payloadOff
                    val payload = buf.copyOfRange(payloadOff, payloadOff + payloadLen)

                    val key = "${InetAddress.getByAddress(dstIp4).hostAddress}:$dstPort:$lPort"
                    var flow = udpFlowByKey[key]
                    if (flow == null || flow.closed) {
                        val fid = nextFlowId.incrementAndGet()
                        val gSock = DatagramSocket()
                        vpnService.protect(gSock)
                        tuneUdpSocket(gSock)
                        val newFlow = UdpFlow(fid, dstIp4, dstPort, gSock, localUdpSock, pkt.socketAddress)
                        udpFlows[fid] = newFlow
                        udpFlowByKey[key] = newFlow
                        synchronized(assocFlows) { assocFlows.add(newFlow) }
                        flow = newFlow

                        // S2C reader from real Game Server -> send to backend (0x02) or local direct for non-game UDP
                        thread(isDaemon = true, name = "HairpinGameUdpRx-$fid") {
                            val rBuf = ByteArray(65535)
                            val rPkt = DatagramPacket(rBuf, rBuf.size)
                            while (running.get() && !newFlow.closed && !gSock.isClosed) {
                                try {
                                    gSock.receive(rPkt)
                                    val rLen = rPkt.length
                                    if (dstPort in NON_GAME_PORTS) {
                                        val s5 = ByteArray(10 + rLen)
                                        s5[3] = 0x01
                                        System.arraycopy(dstIp4, 0, s5, 4, 4)
                                        s5[8] = ((dstPort ushr 8) and 0xFF).toByte()
                                        s5[9] = (dstPort and 0xFF).toByte()
                                        System.arraycopy(rBuf, 0, s5, 10, rLen)
                                        localUdpSock.send(DatagramPacket(s5, s5.size, newFlow.singboxAddr))
                                    } else if (backendUdp != null) {
                                        val s2c = rBuf.copyOfRange(0, rLen)
                                        sendBackendUdp(0x02, fid, dstIp4, dstPort, s2c)
                                    }
                                } catch (_: Exception) {
                                    if (newFlow.closed || gSock.isClosed) break
                                }
                            }
                        }
                    } else {
                        flow.singboxAddr = pkt.socketAddress
                    }

                    // C2S: non-game UDP goes directly from phone; game UDP goes through backend (0x01)
                    if (dstPort in NON_GAME_PORTS) {
                        val dstAddr = InetAddress.getByAddress(dstIp4)
                        flow.gameSock.send(DatagramPacket(payload, payload.size, dstAddr, dstPort))
                    } else if (backendUdp != null) {
                        sendBackendUdp(0x01, flow.flowId, dstIp4, dstPort, payload)
                    }
                } catch (_: Exception) {
                    if (localUdpSock.isClosed || !running.get()) break
                }
            }
        }

        // Wait until sing-box closes the UDP ASSOCIATE TCP control socket
        runCatching {
            val tmp = ByteArray(64)
            while (running.get() && ctrlIn.read(tmp) != -1) {
            }
        }
        runCatching { localUdpSock.close() }
        runCatching { ctrlSock.close() }
        synchronized(assocFlows) {
            for (f in assocFlows) {
                f.close()
                udpFlows.remove(f.flowId)
            }
            assocFlows.clear()
        }
        runCatching { udpThread.interrupt() }
    }
}
