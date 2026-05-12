import Foundation

enum TimerStatus: String, Codable, Sendable {
    case idle
    case running
    case paused

    var displayName: String {
        switch self {
        case .idle:
            "Idle"
        case .running:
            "Running"
        case .paused:
            "Paused"
        }
    }
}
