import Foundation
import Observation

@MainActor
@Observable
final class FocusTimerAppModel {
    private(set) var now: Date
    private(set) var snapshot: FocusTimerSnapshot
    private(set) var sessions: [FocusSession]
    private(set) var persistenceError: String?

    @ObservationIgnored private var engine: FocusTimerEngine
    @ObservationIgnored private let sessionStore: FocusSessionFileStore
    @ObservationIgnored private let activeTimerStore: ActiveTimerStore
    @ObservationIgnored private let commandStore: ProcessedCommandStore
    @ObservationIgnored private let connectivityBridge: PhoneConnectivityBridge
    @ObservationIgnored private var tickerTask: Task<Void, Never>?

    init(
        now: Date = .now,
        sessionStore: FocusSessionFileStore = FocusSessionFileStore(),
        activeTimerStore: ActiveTimerStore = ActiveTimerStore(),
        commandStore: ProcessedCommandStore = ProcessedCommandStore(),
        connectivityBridge: PhoneConnectivityBridge = PhoneConnectivityBridge()
    ) {
        self.now = now
        self.sessionStore = sessionStore
        self.activeTimerStore = activeTimerStore
        self.commandStore = commandStore
        self.connectivityBridge = connectivityBridge

        let loadedSessions = (try? sessionStore.load()) ?? []
        let loadedSnapshot = activeTimerStore.load()?.normalized(at: now) ?? .idle(updatedAt: now)
        sessions = loadedSessions
        snapshot = loadedSnapshot
        engine = FocusTimerEngine(
            snapshot: loadedSnapshot,
            sessions: loadedSessions,
            processedCommandIDs: commandStore.load()
        )

        connectivityBridge.commandHandler = { [weak self] command in
            self?.apply(command)
        }
        connectivityBridge.activate()
        publishSnapshot()
        startTicker()
    }

    deinit {
        tickerTask?.cancel()
    }

    var selectedDuration: DurationPreset {
        snapshot.selectedDuration
    }

    var reportSummary: ReportSummary {
        ReportCalculator.summary(sessions: sessions, activeSnapshot: snapshot, now: now)
    }

    var historySessions: [FocusSession] {
        sessions.sorted { $0.startDate > $1.startDate }
    }

    func selectDuration(_ duration: DurationPreset) {
        guard snapshot.status == .idle else {
            return
        }

        snapshot.selectedDuration = duration
        engine.replaceSnapshot(snapshot)
        activeTimerStore.save(snapshot)
        publishSnapshot()
    }

    func startFromPhone() {
        apply(.start(duration: selectedDuration, origin: .iPhone))
    }

    func pauseFromPhone() {
        apply(.pause(origin: .iPhone))
    }

    func resumeFromPhone() {
        apply(.resume(origin: .iPhone))
    }

    func stopFromPhone() {
        apply(.stop(origin: .iPhone))
    }

    private func apply(_ command: TimerCommand, at date: Date = .now) {
        now = date
        let result = engine.apply(command, at: date)
        snapshot = result.snapshot
        sessions = engine.sessions
        commandStore.save(engine.processedCommandIDs)
        activeTimerStore.save(snapshot)

        if result.savedSession != nil {
            saveSessions()
        }

        publishSnapshot()
    }

    private func saveSessions() {
        do {
            try sessionStore.save(sessions)
            persistenceError = nil
        } catch {
            persistenceError = error.localizedDescription
        }
    }

    private func publishSnapshot() {
        let summary = reportSummary
        let payload = FocusSyncPayload(
            snapshot: snapshot.normalized(at: now),
            todayFocusSeconds: summary.todayFocusSeconds,
            todayCompletedBlocks: summary.todayCompletedBlocks,
            sentAt: now
        )
        connectivityBridge.publish(payload)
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
