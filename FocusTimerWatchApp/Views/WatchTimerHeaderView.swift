import SwiftUI

struct WatchTimerHeaderView: View {
    let snapshot: FocusTimerSnapshot
    let now: Date

    var body: some View {
        ZStack {
            Circle()
                .stroke(.quaternary, lineWidth: 8)

            Circle()
                .trim(from: 0, to: snapshot.progress(at: now))
                .stroke(tint, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.smooth(duration: 0.25), value: snapshot.progress(at: now))

            VStack(spacing: 4) {
                Text(TimeFormatting.digital(snapshot.remainingSeconds(at: now)))
                    .font(.title2.monospacedDigit())
                    .fontWeight(.semibold)
                    .minimumScaleFactor(0.7)

                Label(statusTitle, systemImage: statusImage)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .aspectRatio(1, contentMode: .fit)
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
            "Ready"
        case .running:
            "Focusing"
        case .paused:
            "Paused"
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
