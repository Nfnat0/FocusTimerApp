import XCTest

final class ReportCalculatorTests: XCTestCase {
    func testSummaryCalculatesTodaySevenDaysAndAllTime() throws {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!

        let now = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 5, day: 12, hour: 12)))
        let todayStart = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 5, day: 12, hour: 9)))
        let yesterdayStart = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 5, day: 11, hour: 9)))
        let eightDaysAgoStart = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 5, day: 4, hour: 9)))

        let sessions = [
            makeSession(start: todayStart, seconds: 1_500, blocks: 1),
            makeSession(start: yesterdayStart, seconds: 3_000, blocks: 2),
            makeSession(start: eightDaysAgoStart, seconds: 3_600, blocks: 1)
        ]

        let summary = ReportCalculator.summary(sessions: sessions, now: now, calendar: calendar)

        XCTAssertEqual(summary.todayFocusSeconds, 1_500)
        XCTAssertEqual(summary.todayCompletedBlocks, 1)
        XCTAssertEqual(summary.lastSevenDaysFocusSeconds, 4_500)
        XCTAssertEqual(summary.allTimeFocusSeconds, 8_100)
        XCTAssertEqual(summary.allTimeCompletedBlocks, 4)
    }

    func testSessionEndingTodayCountsTowardTodayAcrossDayBoundary() throws {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!

        let start = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 5, day: 11, hour: 23, minute: 50)))
        let end = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 5, day: 12, hour: 0, minute: 20)))
        let now = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 5, day: 12, hour: 12)))
        let session = FocusSession(
            startDate: start,
            endDate: end,
            blockDurationSeconds: 1_500,
            totalFocusSeconds: 1_800,
            completedBlockCount: 1,
            hadPause: false,
            origin: .iPhone
        )

        let summary = ReportCalculator.summary(sessions: [session], now: now, calendar: calendar)

        XCTAssertEqual(summary.todayFocusSeconds, 1_800)
        XCTAssertEqual(summary.todayCompletedBlocks, 1)
    }

    private func makeSession(start: Date, seconds: TimeInterval, blocks: Int) -> FocusSession {
        FocusSession(
            startDate: start,
            endDate: start.addingTimeInterval(seconds),
            blockDurationSeconds: 1_500,
            totalFocusSeconds: seconds,
            completedBlockCount: blocks,
            hadPause: false,
            origin: .iPhone
        )
    }
}
