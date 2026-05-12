import SwiftUI

struct TimerControlsView: View {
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
                    .controlSize(.large)
                    .frame(maxWidth: .infinity)
                    .tint(.teal)

            case .running:
                HStack(spacing: 12) {
                    Button("Pause", systemImage: "pause.fill", action: pause)
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                        .frame(maxWidth: .infinity)
                        .tint(.teal)

                    Button("Stop", systemImage: "stop.fill", role: .destructive, action: stop)
                        .buttonStyle(.bordered)
                        .controlSize(.large)
                }

            case .paused:
                HStack(spacing: 12) {
                    Button("Resume", systemImage: "play.fill", action: resume)
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                        .frame(maxWidth: .infinity)
                        .tint(.teal)

                    Button("Stop", systemImage: "stop.fill", role: .destructive, action: stop)
                        .buttonStyle(.bordered)
                        .controlSize(.large)
                }
            }
        }
        .buttonBorderShape(.capsule)
    }
}
