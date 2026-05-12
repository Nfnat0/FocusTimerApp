import XCTest

final class FocusTimerEngineTests: XCTestCase {
    private let startDate = Date(timeIntervalSinceReferenceDate: 1_000)

    func testStartInitializesSnapshot() {
        var engine = FocusTimerEngine(snapshot: .idle(selectedDuration: .fifteen, updatedAt: startDate))

        let result = engine.apply(
            .start(duration: .twentyFive, origin: .iPhone, issuedAt: startDate),
            at: startDate
        )

        XCTAssertEqual(result.snapshot.status, .running)
        XCTAssertEqual(result.snapshot.selectedDuration, .twentyFive)
        XCTAssertEqual(result.snapshot.sessionStartDate, startDate)
        XCTAssertEqual(result.snapshot.lastResumeDate, startDate)
        XCTAssertEqual(result.snapshot.completedBlockCount, 0)
        XCTAssertEqual(result.snapshot.origin, .iPhone)
    }

    func testCompletedBlocksAutoIncrementAcrossDurations() {
        var engine = FocusTimerEngine(snapshot: .idle(updatedAt: startDate))
        _ = engine.apply(.start(duration: .five, origin: .iPhone), at: startDate)

        let later = startDate.addingTimeInterval(660)
        XCTAssertEqual(engine.snapshot.completedBlocks(at: later), 2)
        XCTAssertEqual(engine.snapshot.remainingSeconds(at: later), 240)
    }

    func testPauseExcludesPausedTime() {
        var engine = FocusTimerEngine(snapshot: .idle(updatedAt: startDate))
        _ = engine.apply(.start(duration: .five, origin: .iPhone), at: startDate)
        _ = engine.apply(.pause(origin: .iPhone), at: startDate.addingTimeInterval(120))
        _ = engine.apply(.resume(origin: .iPhone), at: startDate.addingTimeInterval(420))

        let result = engine.apply(.stop(origin: .iPhone), at: startDate.addingTimeInterval(480))

        XCTAssertEqual(result.savedSession?.totalFocusSeconds, 180)
        XCTAssertEqual(result.savedSession?.hadPause, true)
    }

    func testResumeContinuesFromPriorProgress() {
        var engine = FocusTimerEngine(snapshot: .idle(updatedAt: startDate))
        _ = engine.apply(.start(duration: .five, origin: .iPhone), at: startDate)
        _ = engine.apply(.pause(origin: .iPhone), at: startDate.addingTimeInterval(100))
        _ = engine.apply(.resume(origin: .iPhone), at: startDate.addingTimeInterval(300))

        XCTAssertEqual(engine.snapshot.focusedSeconds(at: startDate.addingTimeInterval(350)), 150)
    }

    func testStopUnderOneMinuteDoesNotSaveSession() {
        var engine = FocusTimerEngine(snapshot: .idle(updatedAt: startDate))
        _ = engine.apply(.start(duration: .five, origin: .iPhone), at: startDate)

        let result = engine.apply(.stop(origin: .iPhone), at: startDate.addingTimeInterval(59))

        XCTAssertNil(result.savedSession)
        XCTAssertTrue(engine.sessions.isEmpty)
    }

    func testStopAfterPartialBlockSavesFocusTimeWithoutExtraBlock() {
        var engine = FocusTimerEngine(snapshot: .idle(updatedAt: startDate))
        _ = engine.apply(.start(duration: .twentyFive, origin: .iPhone), at: startDate)

        let result = engine.apply(.stop(origin: .iPhone), at: startDate.addingTimeInterval(1_800))

        XCTAssertEqual(result.savedSession?.totalFocusSeconds, 1_800)
        XCTAssertEqual(result.savedSession?.completedBlockCount, 1)
        XCTAssertEqual(engine.sessions.count, 1)
    }

    func testDuplicateCommandIsIgnored() {
        let id = UUID()
        let command = TimerCommand(
            id: id,
            type: .start,
            duration: .ten,
            issuedAt: startDate,
            origin: .appleWatch
        )
        var engine = FocusTimerEngine(snapshot: .idle(updatedAt: startDate))

        let firstResult = engine.apply(command, at: startDate)
        let secondResult = engine.apply(command, at: startDate.addingTimeInterval(10))

        XCTAssertFalse(firstResult.ignoredDuplicate)
        XCTAssertTrue(secondResult.ignoredDuplicate)
        XCTAssertEqual(engine.processedCommandIDs, [id])
        XCTAssertEqual(engine.snapshot.sessionStartDate, startDate)
    }
}
