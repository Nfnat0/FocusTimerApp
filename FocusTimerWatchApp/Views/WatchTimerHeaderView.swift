import SwiftUI

struct WatchTimerHeaderView: View {
    let snapshot: FocusTimerSnapshot
    let now: Date

    var body: some View {
        ZStack {
            Circle()
                .stroke(.quaternary, lineWidth: 10)

            Circle()
                .trim(from: 0, to: snapshot.progress(at: now))
                .stroke(.green, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.smooth(duration: 0.25), value: snapshot.progress(at: now))

            VStack(spacing: 4) {
                Text(TimeFormatting.digital(snapshot.remainingSeconds(at: now)))
                    .font(.title2.monospacedDigit())
                    .fontWeight(.semibold)
                    .minimumScaleFactor(0.7)

                Text(snapshot.status.displayName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityElement(children: .combine)
    }
}
