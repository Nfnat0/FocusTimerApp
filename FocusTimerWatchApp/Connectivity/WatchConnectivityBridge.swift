import Foundation
@preconcurrency import WatchConnectivity

@MainActor
final class WatchConnectivityBridge: NSObject {
    var payloadHandler: ((FocusSyncPayload) -> Void)?

    private var session: WCSession? {
        WCSession.isSupported() ? WCSession.default : nil
    }

    func activate() {
        guard let session else {
            return
        }

        session.delegate = self
        session.activate()
    }

    func send(_ command: TimerCommand) {
        guard let session else {
            return
        }

        guard let data = try? JSONEncoder().encode(command) else {
            return
        }

        let message = ["command": data]

        if session.isReachable {
            session.sendMessage(message, replyHandler: nil) { _ in
                session.transferUserInfo(message)
            }
        } else {
            session.transferUserInfo(message)
        }
    }

    private func receivePayloadData(_ data: Data) {
        guard let payload = try? JSONDecoder().decode(FocusSyncPayload.self, from: data) else {
            return
        }

        payloadHandler?(payload)
    }
}

extension WatchConnectivityBridge: WCSessionDelegate {
    nonisolated func session(
        _ session: WCSession,
        activationDidCompleteWith activationState: WCSessionActivationState,
        error: Error?
    ) { }

    nonisolated func session(
        _ session: WCSession,
        didReceiveApplicationContext applicationContext: [String: Any]
    ) {
        guard let data = applicationContext["payload"] as? Data else {
            return
        }

        Task { @MainActor [weak self] in
            self?.receivePayloadData(data)
        }
    }

    nonisolated func session(
        _ session: WCSession,
        didReceiveMessage message: [String: Any]
    ) {
        guard let data = message["payload"] as? Data else {
            return
        }

        Task { @MainActor [weak self] in
            self?.receivePayloadData(data)
        }
    }
}
