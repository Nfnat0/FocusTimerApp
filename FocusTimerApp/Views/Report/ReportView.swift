import SwiftUI

struct ReportView: View {
    @Environment(FocusTimerAppModel.self) private var model

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ReportMetricView(
                    title: "Today Focus Time",
                    value: TimeFormatting.abbreviated(model.reportSummary.todayFocusSeconds),
                    systemImage: "sun.max"
                )

                ReportMetricView(
                    title: "Today Completed Blocks",
                    value: "\(model.reportSummary.todayCompletedBlocks)",
                    systemImage: "checkmark.seal"
                )

                ReportMetricView(
                    title: "Last 7 Days",
                    value: TimeFormatting.abbreviated(model.reportSummary.lastSevenDaysFocusSeconds),
                    systemImage: "calendar.badge.clock"
                )

                ReportMetricView(
                    title: "All-Time Focus",
                    value: TimeFormatting.abbreviated(model.reportSummary.allTimeFocusSeconds),
                    systemImage: "hourglass"
                )

                ReportMetricView(
                    title: "All-Time Blocks",
                    value: "\(model.reportSummary.allTimeCompletedBlocks)",
                    systemImage: "square.stack.3d.up"
                )
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
}
