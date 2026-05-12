import SwiftUI

struct WatchControlsView: View {
    let status: TimerStatus
    let start: () -> Void
    let pause: () -> Void
    let resume: () -> Void
    let stop: () -> Void

    var body: some View {
        Group {
            switch status {
            case .idle:
                Button("Start", systemImage: "play.fill", action: start)
                    .buttonStyle(.borderedProminent)
                    .tint(.teal)

            case .running:
                HStack(spacing: 8) {
                    Button("Pause", systemImage: "pause.fill", action: pause)
                        .buttonStyle(.borderedProminent)
                        .tint(.teal)

                    Button("Stop", systemImage: "stop.fill", role: .destructive, action: stop)
                        .buttonStyle(.bordered)
                }

            case .paused:
                HStack(spacing: 8) {
                    Button("Resume", systemImage: "play.fill", action: resume)
                        .buttonStyle(.borderedProminent)
                        .tint(.teal)

                    Button("Stop", systemImage: "stop.fill", role: .destructive, action: stop)
                        .buttonStyle(.bordered)
                }
            }
        }
        .buttonBorderShape(.capsule)
        .controlSize(.large)
    }
}
