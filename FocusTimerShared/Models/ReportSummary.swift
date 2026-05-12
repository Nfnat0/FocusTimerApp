import Foundation

struct ReportSummary: Equatable, Sendable {
    var todayFocusSeconds: TimeInterval
    var todayCompletedBlocks: Int
    var lastSevenDaysFocusSeconds: TimeInterval
    var allTimeFocusSeconds: TimeInterval
    var allTimeCompletedBlocks: Int

    static let empty = ReportSummary(
        todayFocusSeconds: 0,
        todayCompletedBlocks: 0,
        lastSevenDaysFocusSeconds: 0,
        allTimeFocusSeconds: 0,
        allTimeCompletedBlocks: 0
    )
}
