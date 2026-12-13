//
//  PacketTunnelProvider.swift
//  SingBoxPacketTunnel
//
//  Created by GFWFighter on 7/24/1402 AP.
//

import NetworkExtension

class PacketTunnelProvider: ExtensionProvider {

    private var upload: Int64 = 0
    private var download: Int64 = 0
    private var hairpinBridge: HairpinBridge?
    // private var trafficLock: NSLock = NSLock()
    
    // var trafficReader: TrafficReader!
    
    override func startTunnel(options: [String : NSObject]?) async throws {
//    override func startTunnel(options: [String : NSObject]?, completionHandler: @escaping (Error?) -> Void) {

        NSLog("H?C1")
        let cfgPath = (options?["Config"] as? String).flatMap { $0.isEmpty ? nil : $0 }
            ?? UserDefaults(suiteName: FilePath.groupName)?.string(forKey: "WireBox.ActiveConfigPath")
        if let cfgPath, !cfgPath.isEmpty,
           let hpTarget = HairpinBridge.prepareConfigAndExtractTarget(configPath: cfgPath) {
            hairpinBridge?.stop()
            let bridge = HairpinBridge(target: hpTarget)
            bridge.start()
            hairpinBridge = bridge
        }
        do {
            try await super.startTunnel(options: options)
        } catch {
            hairpinBridge?.stop()
            hairpinBridge = nil
            WidgetShared.saveServiceStatus("stopped")
            throw error
        }
        // the home screen widget follows the tunnel, also while the app does not run
        WidgetShared.saveServiceStatus("started")
        /*trafficReader = TrafficReader { [unowned self] traffic in
            trafficLock.lock()
            upload += traffic.up
            download += traffic.down
            trafficLock.unlock()
        }*/
    }
    
    override func stopTunnel(with reason: NEProviderStopReason) async {
        hairpinBridge?.stop()
        hairpinBridge = nil
        await super.stopTunnel(with: reason)
        WidgetShared.saveServiceStatus("stopped")
    }

    override func handleAppMessage(_ messageData: Data) async -> Data? {
        
        let message = String(data: messageData, encoding: .utf8)
//        NSLog("H?C2"+message??"")
        switch message {
        case "stats":
            return "\(upload),\(download)".data(using: .utf8)!
        default:
            return nil
        }
    }
}
