import Foundation

struct FocusTimerEngineResult: Equatable, Sendable {
    var snapshot: FocusTimerSnapshot
    var savedSession: FocusSession?
    var ignoredDuplicate: Bool
}
