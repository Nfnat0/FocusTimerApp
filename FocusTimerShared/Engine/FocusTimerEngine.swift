import Foundation

struct FocusTimerEngine: Sendable {
    private(set) var snapshot: FocusTimerSnapshot
    private(set) var sessions: [FocusSession]
    private(set) var processedCommandIDs: [UUID]

    init(
        snapshot: FocusTimerSnapshot = .idle(),
        sessions: [FocusSession] = [],
        processedCommandIDs: [UUID] = []
    ) {
        self.snapshot = snapshot
        self.sessions = sessions
        self.processedCommandIDs = Array(processedCommandIDs.suffix(50))
    }

    mutating func apply(
        _ command: TimerCommand,
        at date: Date = .now
    ) -> FocusTimerEngineResult {
        if processedCommandIDs.contains(command.id) {
            return FocusTimerEngineResult(
                snapshot: snapshot.normalized(at: date),
                savedSession: nil,
                ignoredDuplicate: true
            )
        }

        recordProcessedCommand(command.id)

        switch command.type {
        case .start:
            start(duration: command.duration ?? snapshot.selectedDuration, origin: command.origin, at: date)
            return FocusTimerEngineResult(snapshot: snapshot.normalized(at: date), savedSession: nil, ignoredDuplicate: false)

        case .pause:
            pause(at: date)
            return FocusTimerEngineResult(snapshot: snapshot.normalized(at: date), savedSession: nil, ignoredDuplicate: false)

        case .resume:
            resume(at: date)
            return FocusTimerEngineResult(snapshot: snapshot.normalized(at: date), savedSession: nil, ignoredDuplicate: false)

        case .stop:
            let savedSession = stop(at: date)
            return FocusTimerEngineResult(snapshot: snapshot.normalized(at: date), savedSession: savedSession, ignoredDuplicate: false)

        case .requestSnapshot:
            return FocusTimerEngineResult(snapshot: snapshot.normalized(at: date), savedSession: nil, ignoredDuplicate: false)
        }
    }

    mutating func replaceSnapshot(_ newSnapshot: FocusTimerSnapshot) {
        snapshot = newSnapshot
    }

    private mutating func recordProcessedCommand(_ id: UUID) {
        processedCommandIDs.append(id)
        processedCommandIDs = Array(processedCommandIDs.suffix(50))
    }

    private mutating func start(duration: DurationPreset, origin: FocusOrigin, at date: Date) {
        guard snapshot.status == .idle else {
            return
        }

        snapshot = FocusTimerSnapshot(
            status: .running,
            selectedDuration: duration,
            sessionStartDate: date,
            lastResumeDate: date,
            accumulatedFocusSeconds: 0,
            completedBlockCount: 0,
            hasPaused: false,
            origin: origin,
            updatedAt: date
        )
    }

    private mutating func pause(at date: Date) {
        guard snapshot.status == .running else {
            return
        }

        snapshot.accumulatedFocusSeconds = snapshot.focusedSeconds(at: date)
        snapshot.completedBlockCount = snapshot.completedBlocks(at: date)
        snapshot.lastResumeDate = nil
        snapshot.status = .paused
        snapshot.hasPaused = true
        snapshot.updatedAt = date
    }

    private mutating func resume(at date: Date) {
        guard snapshot.status == .paused else {
            return
        }

        snapshot.status = .running
        snapshot.lastResumeDate = date
        snapshot.updatedAt = date
    }

    private mutating func stop(at date: Date) -> FocusSession? {
        guard snapshot.status != .idle else {
            return nil
        }

        let finalFocusSeconds = snapshot.focusedSeconds(at: date)
        let completedBlocks = Int(finalFocusSeconds / snapshot.selectedDuration.seconds)
        let selectedDuration = snapshot.selectedDuration
        let previousSnapshot = snapshot

        snapshot = .idle(selectedDuration: selectedDuration, updatedAt: date)

        guard finalFocusSeconds >= 60 else {
            return nil
        }

        let session = FocusSession(
            startDate: previousSnapshot.sessionStartDate ?? date,
            endDate: date,
            blockDurationSeconds: selectedDuration.seconds,
            totalFocusSeconds: finalFocusSeconds,
            completedBlockCount: completedBlocks,
            hadPause: previousSnapshot.hasPaused,
            origin: previousSnapshot.origin
        )

        sessions.append(session)
        return session
    }
}
