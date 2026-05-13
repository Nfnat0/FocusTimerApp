import Foundation

enum AppTab: CaseIterable, Identifiable, Hashable {
    case timer
    case report
    case history

    var id: Self { self }

    var title: String {
        switch self {
        case .timer:
            "Timer"
        case .report:
            "Report"
        case .history:
            "History"
        }
    }

    var systemImage: String {
        switch self {
        case .timer:
            "timer"
        case .report:
            "chart.bar"
        case .history:
            "clock.arrow.circlepath"
        }
    }
}
