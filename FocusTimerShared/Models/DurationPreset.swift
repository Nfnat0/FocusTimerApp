import Foundation

enum DurationPreset: Int, CaseIterable, Codable, Identifiable, Sendable {
    case five = 300
    case ten = 600
    case fifteen = 900
    case twentyFive = 1_500
    case fortyFive = 2_700
    case sixty = 3_600

    var id: Int { rawValue }

    var seconds: TimeInterval {
        TimeInterval(rawValue)
    }

    var minutes: Int {
        rawValue / 60
    }

    var title: String {
        "\(minutes) min"
    }
}
