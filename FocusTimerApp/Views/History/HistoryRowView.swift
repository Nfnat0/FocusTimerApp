import SwiftUI

struct HistoryRowView: View {
    let session: FocusSession

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(session.startDate.formatted(date: .abbreviated, time: .omitted))
                        .font(.headline)

                    Text(timeRange)
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Text(TimeFormatting.abbreviated(session.totalFocusSeconds))
                    .font(.title3.monospacedDigit())
                    .fontWeight(.semibold)
            }

            HStack(spacing: 12) {
                Label("\(session.completedBlockCount)", systemImage: "checkmark.circle")
                Label(TimeFormatting.minutes(session.blockDurationSeconds), systemImage: "repeat")

                Spacer()

                Text(session.origin.displayName)
            }
            .font(.callout)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 6)
        .accessibilityElement(children: .combine)
    }

    private var timeRange: String {
        let start = session.startDate.formatted(date: .omitted, time: .shortened)
        let end = session.endDate.formatted(date: .omitted, time: .shortened)
        return "\(start) - \(end)"
    }
}
