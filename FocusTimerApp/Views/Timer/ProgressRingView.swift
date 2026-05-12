import SwiftUI

struct ProgressRingView<Content: View>: View {
    let progress: Double
    @ViewBuilder let content: Content

    var body: some View {
        ZStack {
            Circle()
                .stroke(.quaternary, lineWidth: 16)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(.green, style: StrokeStyle(lineWidth: 16, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.smooth(duration: 0.25), value: progress)

            content
                .padding()
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityElement(children: .combine)
    }
}
