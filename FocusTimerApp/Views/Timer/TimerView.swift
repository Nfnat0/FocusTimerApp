import SwiftUI

struct TimerView: View {
    @Environment(FocusTimerAppModel.self) private var model

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                TimerHeaderView(snapshot: model.snapshot, now: model.now)

                TimerStatsRowView(
                    completedBlocks: model.snapshot.completedBlocks(at: model.now),
                    todayFocusSeconds: model.reportSummary.todayFocusSeconds
                )

                DurationPresetPickerView(
                    selectedDuration: model.selectedDuration,
                    isEnabled: model.snapshot.status == .idle,
                    selectDuration: model.selectDuration
                )

                TimerControlsView(
                    status: model.snapshot.status,
                    start: model.startFromPhone,
                    pause: model.pauseFromPhone,
                    resume: model.resumeFromPhone,
                    stop: model.stopFromPhone
                )

                if let persistenceError = model.persistenceError {
                    Text("History could not be saved: \(persistenceError)")
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    NavigationStack {
        TimerView()
            .environment(FocusTimerAppModel())
    }
}
