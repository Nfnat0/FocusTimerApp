import SwiftUI

struct TimerStatsRowView: View {
    let completedBlocks: Int
    let todayFocusSeconds: TimeInterval

    var body: some View {
        HStack(spacing: 12) {
            MetricTileView(
                title: "Completed Blocks",
                value: "\(completedBlocks)",
                systemImage: "checkmark.circle"
            )

            MetricTileView(
                title: "Today",
                value: TimeFormatting.abbreviated(todayFocusSeconds),
                systemImage: "calendar"
            )
        }
    }
}
