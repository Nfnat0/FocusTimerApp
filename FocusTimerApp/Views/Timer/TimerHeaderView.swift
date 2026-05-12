import SwiftUI

struct TimerHeaderView: View {
    let snapshot: FocusTimerSnapshot
    let now: Date

    var body: some View {
        VStack(spacing: 18) {
            ProgressRingView(progress: snapshot.progress(at: now)) {
                VStack(spacing: 8) {
                    Text(TimeFormatting.digital(snapshot.remainingSeconds(at: now)))
                        .font(.largeTitle.monospacedDigit())
                        .fontWeight(.semibold)
                        .minimumScaleFactor(0.7)
                        .accessibilityLabel("Remaining time \(TimeFormatting.digital(snapshot.remainingSeconds(at: now)))")

                    Text(snapshot.status.displayName)
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(maxWidth: 280)

            Text("\(snapshot.selectedDuration.title) focus blocks")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(.background, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}
