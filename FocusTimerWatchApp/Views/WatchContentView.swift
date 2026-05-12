import SwiftUI

struct WatchContentView: View {
    @Environment(WatchAppModel.self) private var model

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    WatchTimerHeaderView(snapshot: model.snapshot, now: model.now)

                    WatchStatsView(
                        completedBlocks: model.snapshot.completedBlocks(at: model.now),
                        todayFocusSeconds: model.visibleTodayFocusSeconds
                    )

                    WatchDurationPickerView(
                        selectedDuration: model.selectedDuration,
                        isEnabled: model.snapshot.status == .idle,
                        selectDuration: model.selectDuration
                    )

                    WatchControlsView(
                        status: model.snapshot.status,
                        start: model.start,
                        pause: model.pause,
                        resume: model.resume,
                        stop: model.stop
                    )
                }
                .padding(.vertical)
            }
            .navigationTitle("Focus")
        }
    }
}
