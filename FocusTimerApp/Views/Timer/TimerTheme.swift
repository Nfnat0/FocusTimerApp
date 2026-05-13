import SwiftUI

enum TimerTheme: String, CaseIterable, Identifiable {
    case forest
    case ocean
    case sunset
    case berry

    var id: String {
        rawValue
    }

    var title: String {
        switch self {
        case .forest:
            "Forest"
        case .ocean:
            "Ocean"
        case .sunset:
            "Sunset"
        case .berry:
            "Berry"
        }
    }

    var systemImage: String {
        switch self {
        case .forest:
            "leaf.fill"
        case .ocean:
            "drop.fill"
        case .sunset:
            "sun.max.fill"
        case .berry:
            "sparkles"
        }
    }

    var primaryColor: Color {
        switch self {
        case .forest:
            .teal
        case .ocean:
            .blue
        case .sunset:
            .orange
        case .berry:
            .purple
        }
    }

    var secondaryColor: Color {
        switch self {
        case .forest:
            .mint
        case .ocean:
            .cyan
        case .sunset:
            .pink
        case .berry:
            .pink
        }
    }

    var tertiaryColor: Color {
        switch self {
        case .forest:
            .green
        case .ocean:
            .indigo
        case .sunset:
            .purple
        case .berry:
            .indigo
        }
    }

    var progressGradientColors: [Color] {
        [
            primaryColor,
            secondaryColor,
            tertiaryColor,
            primaryColor
        ]
    }

    var backgroundGradientColors: [Color] {
        [
            primaryColor.opacity(0.16),
            secondaryColor.opacity(0.10),
            Color(.systemBackground)
        ]
    }

    var trackColor: Color {
        primaryColor.opacity(0.14)
    }
}
