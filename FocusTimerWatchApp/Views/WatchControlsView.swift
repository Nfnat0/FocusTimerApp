import SwiftUI

struct WatchControlsView: View {
    let status: TimerStatus
    let start: () -> Void
    let pause: () -> Void
    let resume: () -> Void
    let stop: () -> Void

    var body: some View {
        VStack(spacing: 8) {
            switch status {
            case .idle:
                Button("Start", systemImage: "play.fill", action: start)
                    .buttonStyle(.borderedProminent)

            case .running:
                Button("Pause", systemImage: "pause.fill", action: pause)
                    .buttonStyle(.borderedProminent)

                Button("Stop", systemImage: "stop.fill", role: .destructive, action: stop)
                    .buttonStyle(.bordered)

            case .paused:
                Button("Resume", systemImage: "play.fill", action: resume)
                    .buttonStyle(.borderedProminent)

                Button("Stop", systemImage: "stop.fill", role: .destructive, action: stop)
                    .buttonStyle(.bordered)
            }
        }
        .buttonBorderShape(.capsule)
    }
}
