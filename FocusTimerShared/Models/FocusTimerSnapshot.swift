import Foundation

struct FocusTimerSnapshot: Codable, Equatable, Sendable {
    var status: TimerStatus
    var selectedDuration: DurationPreset
    var sessionStartDate: Date?
    var lastResumeDate: Date?
    var accumulatedFocusSeconds: TimeInterval
    var completedBlockCount: Int
    var hasPaused: Bool
    var origin: FocusOrigin
    var updatedAt: Date

    static func idle(
        selectedDuration: DurationPreset = .twentyFive,
        updatedAt: Date = .now
    ) -> FocusTimerSnapshot {
        FocusTimerSnapshot(
            status: .idle,
            selectedDuration: selectedDuration,
            sessionStartDate: nil,
            lastResumeDate: nil,
            accumulatedFocusSeconds: 0,
            completedBlockCount: 0,
            hasPaused: false,
            origin: .iPhone,
            updatedAt: updatedAt
        )
    }

    var isActive: Bool {
        status != .idle
    }

    func focusedSeconds(at date: Date) -> TimeInterval {
        guard status == .running, let lastResumeDate else {
            return max(0, accumulatedFocusSeconds)
        }

        return max(0, accumulatedFocusSeconds + date.timeIntervalSince(lastResumeDate))
    }

    func completedBlocks(at date: Date) -> Int {
        let blockLength = selectedDuration.seconds
        guard blockLength > 0 else {
            return 0
        }

        return max(0, Int(focusedSeconds(at: date) / blockLength))
    }

    func remainingSeconds(at date: Date) -> TimeInterval {
        guard status != .idle else {
            return selectedDuration.seconds
        }

        let blockLength = selectedDuration.seconds
        let focusedSeconds = focusedSeconds(at: date)
        let remainder = focusedSeconds.truncatingRemainder(dividingBy: blockLength)

        if focusedSeconds > 0, remainder == 0 {
            return blockLength
        }

        return max(0, blockLength - remainder)
    }

    func progress(at date: Date) -> Double {
        guard status != .idle else {
            return 0
        }

        let blockLength = selectedDuration.seconds
        guard blockLength > 0 else {
            return 0
        }

        let remainder = focusedSeconds(at: date).truncatingRemainder(dividingBy: blockLength)
        return min(1, max(0, remainder / blockLength))
    }

    func normalized(at date: Date) -> FocusTimerSnapshot {
        var copy = self
        copy.completedBlockCount = completedBlocks(at: date)
        copy.updatedAt = date
        return copy
    }
}
