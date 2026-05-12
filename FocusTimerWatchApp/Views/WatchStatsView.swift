import SwiftUI

struct WatchStatsView: View {
    let completedBlocks: Int
    let todayFocusSeconds: TimeInterval

    var body: some View {
        HStack {
            Label("\(completedBlocks)", systemImage: "checkmark.circle")
            Spacer()
            Label(TimeFormatting.abbreviated(todayFocusSeconds), systemImage: "calendar")
        }
        .font(.caption)
        .foregroundStyle(.secondary)
        .accessibilityElement(children: .combine)
    }
}
