import SwiftUI

struct TimerHeaderView: View {
    let snapshot: FocusTimerSnapshot
    let now: Date

    var body: some View {
        VStack(spacing: 14) {
            ProgressRingView(
                progress: snapshot.progress(at: now),
                tint: tint
            ) {
                VStack(spacing: 8) {
                    Text(TimeFormatting.digital(snapshot.remainingSeconds(at: now)))
                        .font(.largeTitle.monospacedDigit())
                        .fontWeight(.semibold)
                        .minimumScaleFactor(0.7)
                        .accessibilityLabel("Remaining time \(TimeFormatting.digital(snapshot.remainingSeconds(at: now)))")

                    Label(statusTitle, systemImage: statusImage)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(maxWidth: 168)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .padding(.horizontal)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(.white.opacity(0.28), lineWidth: 1)
        }
        .accessibilityElement(children: .combine)
    }

    private var tint: Color {
        switch snapshot.status {
        case .idle:
            .teal
        case .running:
            .mint
        case .paused:
            .orange
        }
    }

    private var statusTitle: String {
        switch snapshot.status {
        case .idle:
            "Ready, \(snapshot.selectedDuration.title)"
        case .running:
            "Focusing, \(snapshot.selectedDuration.title)"
        case .paused:
            "Paused, \(snapshot.selectedDuration.title)"
        }
    }

    private var statusImage: String {
        switch snapshot.status {
        case .idle:
            "sparkle"
        case .running:
            "leaf.fill"
        case .paused:
            "pause.fill"
        }
    }
}
