import Foundation

struct FocusSyncPayload: Codable, Equatable, Sendable {
    var snapshot: FocusTimerSnapshot
    var todayFocusSeconds: TimeInterval
    var todayCompletedBlocks: Int
    var sentAt: Date
}
