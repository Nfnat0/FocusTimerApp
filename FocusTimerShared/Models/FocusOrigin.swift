import Foundation

enum FocusOrigin: String, Codable, CaseIterable, Identifiable, Sendable {
    case iPhone
    case appleWatch = "Apple Watch"

    var id: String { rawValue }

    var displayName: String {
        rawValue
    }
}
