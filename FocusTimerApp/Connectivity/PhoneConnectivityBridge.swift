import Foundation
@preconcurrency import WatchConnectivity

@MainActor
final class PhoneConnectivityBridge: NSObject {
    var commandHandler: ((TimerCommand) -> Void)?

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

    func publish(_ payload: FocusSyncPayload) {
        guard let data = try? JSONEncoder().encode(payload) else {
            return
        }

        try? session?.updateApplicationContext(["payload": data])
    }

    private func receiveCommandData(_ data: Data) {
        guard let command = try? JSONDecoder().decode(TimerCommand.self, from: data) else {
            return
        }

        commandHandler?(command)
    }
}

extension PhoneConnectivityBridge: WCSessionDelegate {
    nonisolated func session(
        _ session: WCSession,
        activationDidCompleteWith activationState: WCSessionActivationState,
        error: Error?
    ) { }

    nonisolated func sessionDidBecomeInactive(_ session: WCSession) { }

    nonisolated func sessionDidDeactivate(_ session: WCSession) {
        session.activate()
    }

    nonisolated func session(
        _ session: WCSession,
        didReceiveMessage message: [String: Any]
    ) {
        guard let data = message["command"] as? Data else {
            return
        }

        Task { @MainActor [weak self] in
            self?.receiveCommandData(data)
        }
    }

    nonisolated func session(
        _ session: WCSession,
        didReceiveUserInfo userInfo: [String: Any] = [:]
    ) {
        guard let data = userInfo["command"] as? Data else {
            return
        }

        Task { @MainActor [weak self] in
            self?.receiveCommandData(data)
        }
    }
}
