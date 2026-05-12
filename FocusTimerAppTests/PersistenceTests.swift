import XCTest

final class PersistenceTests: XCTestCase {
    func testSessionJsonPersistenceRoundTrips() throws {
        let directoryURL = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        let fileURL = directoryURL.appendingPathComponent("sessions.json")
        let store = FocusSessionFileStore(fileURL: fileURL)
        let session = FocusSession(
            startDate: Date(timeIntervalSinceReferenceDate: 10),
            endDate: Date(timeIntervalSinceReferenceDate: 1_510),
            blockDurationSeconds: 1_500,
            totalFocusSeconds: 1_500,
            completedBlockCount: 1,
            hadPause: true,
            origin: .appleWatch
        )

        try store.save([session])

        XCTAssertEqual(try store.load(), [session])
    }

    func testActiveTimerPersistenceRoundTrips() throws {
        let defaults = try makeIsolatedDefaults()
        let store = ActiveTimerStore(defaults: defaults)
        let snapshot = FocusTimerSnapshot(
            status: .running,
            selectedDuration: .ten,
            sessionStartDate: Date(timeIntervalSinceReferenceDate: 20),
            lastResumeDate: Date(timeIntervalSinceReferenceDate: 20),
            accumulatedFocusSeconds: 0,
            completedBlockCount: 0,
            hasPaused: false,
            origin: .appleWatch,
            updatedAt: Date(timeIntervalSinceReferenceDate: 20)
        )

        store.save(snapshot)

        XCTAssertEqual(store.load(), snapshot)
    }

    func testProcessedCommandPersistenceCapsAtFiftyIds() throws {
        let defaults = try makeIsolatedDefaults()
        let store = ProcessedCommandStore(defaults: defaults)
        let ids = (0..<60).map { _ in UUID() }

        store.save(ids)

        XCTAssertEqual(store.load(), Array(ids.suffix(50)))
    }

    private func makeIsolatedDefaults() throws -> UserDefaults {
        let suiteName = "FocusTimerAppTests-\(UUID().uuidString)"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suiteName))
        defaults.removePersistentDomain(forName: suiteName)
        return defaults
    }
}
