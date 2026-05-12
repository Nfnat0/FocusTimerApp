import SwiftUI

struct HistoryRowView: View {
    let session: FocusSession

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(session.startDate.formatted(date: .abbreviated, time: .shortened))
                .font(.headline)

            HStack {
                Label(TimeFormatting.abbreviated(session.totalFocusSeconds), systemImage: "timer")
                Spacer()
                Label("\(session.completedBlockCount)", systemImage: "checkmark.circle")
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)

            HStack {
                Text("\(TimeFormatting.minutes(session.blockDurationSeconds)) blocks")
                Spacer()
                Text(session.origin.displayName)
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 6)
        .accessibilityElement(children: .combine)
    }
}
