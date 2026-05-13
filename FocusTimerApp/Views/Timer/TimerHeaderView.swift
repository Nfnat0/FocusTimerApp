import SwiftUI

struct TimerHeaderView: View {
    let snapshot: FocusTimerSnapshot
    let now: Date
    var ringMaximumSize: CGFloat? = nil

    @ScaledMetric(relativeTo: .largeTitle) private var timeFontSize = 64

    var body: some View {
        VStack(spacing: 14) {
            ProgressRingView(
                progress: snapshot.progress(at: now),
                tint: tint
            ) {
                VStack(spacing: 8) {
                    Label(statusTitle, systemImage: statusImage)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(TimeFormatting.digital(snapshot.remainingSeconds(at: now)))
                        .font(.system(size: timeFontSize, weight: .semibold, design: .rounded).monospacedDigit())
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .accessibilityLabel("Remaining time \(TimeFormatting.digital(snapshot.remainingSeconds(at: now)))")
                }
            }
            .frame(maxWidth: ringMaximumSize ?? .infinity)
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
