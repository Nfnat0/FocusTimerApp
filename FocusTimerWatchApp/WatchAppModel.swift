import Foundation
import Observation

@MainActor
@Observable
final class WatchAppModel {
    private(set) var now: Date
    private(set) var snapshot: FocusTimerSnapshot
    private(set) var todayFocusSeconds: TimeInterval
    private(set) var todayCompletedBlocks: Int

    @ObservationIgnored private var engine: FocusTimerEngine
    @ObservationIgnored private let connectivityBridge: WatchConnectivityBridge
    @ObservationIgnored private var tickerTask: Task<Void, Never>?

    init(
        now: Date = .now,
        connectivityBridge: WatchConnectivityBridge = WatchConnectivityBridge()
    ) {
        let initialSnapshot = FocusTimerSnapshot.idle(updatedAt: now)
        self.now = now
        snapshot = initialSnapshot
        todayFocusSeconds = 0
        todayCompletedBlocks = 0
        engine = FocusTimerEngine(snapshot: initialSnapshot)
        self.connectivityBridge = connectivityBridge

        connectivityBridge.payloadHandler = { [weak self] payload in
            self?.apply(payload)
        }
        connectivityBridge.activate()
        startTicker()
        requestSnapshot()
    }

    deinit {
        tickerTask?.cancel()
    }

    var selectedDuration: DurationPreset {
        snapshot.selectedDuration
    }

    var visibleTodayFocusSeconds: TimeInterval {
        guard
            snapshot.status != .idle,
            let sessionStartDate = snapshot.sessionStartDate,
            Calendar.current.isDateInToday(sessionStartDate)
        else {
            return todayFocusSeconds
        }

        let syncedFocusSeconds = snapshot.focusedSeconds(at: snapshot.updatedAt)
        let currentFocusSeconds = snapshot.focusedSeconds(at: now)
        return todayFocusSeconds + max(0, currentFocusSeconds - syncedFocusSeconds)
    }

    func selectDuration(_ duration: DurationPreset) {
        guard snapshot.status == .idle else {
            return
        }

        snapshot.selectedDuration = duration
        engine.replaceSnapshot(snapshot)
    }

    func start() {
        sendAndApply(.start(duration: selectedDuration, origin: .appleWatch))
    }

    func pause() {
        sendAndApply(.pause(origin: .appleWatch))
    }

    func resume() {
        sendAndApply(.resume(origin: .appleWatch))
    }

    func stop() {
        sendAndApply(.stop(origin: .appleWatch))
    }

    private func requestSnapshot() {
        connectivityBridge.send(.requestSnapshot(origin: .appleWatch))
    }

    private func sendAndApply(_ command: TimerCommand) {
        let date = Date()
        now = date
        let result = engine.apply(command, at: date)
        snapshot = result.snapshot
        connectivityBridge.send(command)
    }

    private func apply(_ payload: FocusSyncPayload) {
        now = payload.sentAt
        snapshot = payload.snapshot
        todayFocusSeconds = payload.todayFocusSeconds
        todayCompletedBlocks = payload.todayCompletedBlocks
        engine.replaceSnapshot(payload.snapshot)
    }

    private func startTicker() {
        tickerTask = Task { @MainActor [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1))
                self?.now = .now
            }
        }
    }
}
