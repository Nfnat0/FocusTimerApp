import SwiftUI

struct ReportView: View {
    @Environment(FocusTimerAppModel.self) private var model

    var body: some View {
        let summary = model.reportSummary

        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Today")
                        .font(.title2)
                        .bold()

                    Text("Current active session included.")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }

                HStack(spacing: 12) {
                    ReportMetricView(
                        title: "Focus Time",
                        value: TimeFormatting.abbreviated(summary.todayFocusSeconds),
                        systemImage: "sun.max"
                    )

                    ReportMetricView(
                        title: "Blocks",
                        value: "\(summary.todayCompletedBlocks)",
                        systemImage: "checkmark.seal"
                    )
                }

                ReportMetricView(
                    title: "Last 7 Days",
                    value: TimeFormatting.abbreviated(summary.lastSevenDaysFocusSeconds),
                    systemImage: "calendar.badge.clock"
                )

                ReportMetricView(
                    title: "All-Time Focus",
                    value: TimeFormatting.abbreviated(summary.allTimeFocusSeconds),
                    systemImage: "hourglass"
                )

                ReportMetricView(
                    title: "All-Time Blocks",
                    value: "\(summary.allTimeCompletedBlocks)",
                    systemImage: "square.stack.3d.up"
                )
            }
            .padding()
        }
        .background {
            LinearGradient(
                colors: [
                    .mint.opacity(0.12),
                    Color(.systemBackground)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        }
    }
}
