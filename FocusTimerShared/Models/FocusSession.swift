import Foundation

struct FocusSession: Codable, Equatable, Identifiable, Sendable {
    var id: UUID
    var startDate: Date
    var endDate: Date
    var blockDurationSeconds: TimeInterval
    var totalFocusSeconds: TimeInterval
    var completedBlockCount: Int
    var hadPause: Bool
    var origin: FocusOrigin

    init(
        id: UUID = UUID(),
        startDate: Date,
        endDate: Date,
        blockDurationSeconds: TimeInterval,
        totalFocusSeconds: TimeInterval,
        completedBlockCount: Int,
        hadPause: Bool,
        origin: FocusOrigin
    ) {
        self.id = id
        self.startDate = startDate
        self.endDate = endDate
        self.blockDurationSeconds = blockDurationSeconds
        self.totalFocusSeconds = totalFocusSeconds
        self.completedBlockCount = completedBlockCount
        self.hadPause = hadPause
        self.origin = origin
    }
}
