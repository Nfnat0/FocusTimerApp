import SwiftUI

struct TimerView: View {
    @Environment(FocusTimerAppModel.self) private var model
    @State private var showsStopConfirmation = false

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                ScrollView {
                    VStack(spacing: 16) {
                        TimerHeaderView(
                            snapshot: model.snapshot,
                            now: model.now,
                            ringMaximumSize: timerRingMaximumSize(in: geometry.size)
                        )

                        TimerStatsRowView(
                            completedBlocks: model.snapshot.completedBlocks(at: model.now),
                            todayFocusSeconds: model.reportSummary.todayFocusSeconds
                        )

                        DurationPresetPickerView(
                            selectedDuration: model.selectedDuration,
                            isEnabled: model.snapshot.status == .idle,
                            selectDuration: model.selectDuration
                        )

                        if let persistenceError = model.persistenceError {
                            Text("History could not be saved: \(persistenceError)")
                                .font(.footnote)
                                .foregroundStyle(.red)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 12)
                    .padding(.bottom, 16)
                }

                TimerControlsView(
                    status: model.snapshot.status,
                    start: model.startFromPhone,
                    pause: model.pauseFromPhone,
                    resume: model.resumeFromPhone,
                    stop: requestStop
                )
                .padding(.horizontal)
                .padding(.top, 6)
                .padding(.bottom, 0)
                .background(.regularMaterial)
                .offset(y: 10)
            }
            .background {
                LinearGradient(
                    colors: [
                        .mint.opacity(0.14),
                        .teal.opacity(0.08),
                        Color(.systemBackground)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            }
        }
        .confirmationDialog(
            "Stop this focus session?",
            isPresented: $showsStopConfirmation,
            titleVisibility: .visible
        ) {
            Button("Stop and Save", role: .destructive, action: model.stopFromPhone)
            Button("Keep Focusing", role: .cancel) {}
        } message: {
            Text("Focused time so far will be saved to History.")
        }
    }

    private func requestStop() {
        if model.snapshot.focusedSeconds(at: model.now) >= 60 {
            showsStopConfirmation = true
        } else {
            model.stopFromPhone()
        }
    }

    private func timerRingMaximumSize(in size: CGSize) -> CGFloat {
        min(size.width - 64, max(176, size.height * 0.31))
    }
}

#Preview {
    NavigationStack {
        TimerView()
            .environment(FocusTimerAppModel())
    }
}
