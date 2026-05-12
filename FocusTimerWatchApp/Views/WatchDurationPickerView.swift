import SwiftUI

struct WatchDurationPickerView: View {
    let selectedDuration: DurationPreset
    let isEnabled: Bool
    let selectDuration: (DurationPreset) -> Void

    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 6) {
                ForEach(DurationPreset.allCases) { duration in
                    Button(duration.title) {
                        selectDuration(duration)
                    }
                    .buttonStyle(.bordered)
                    .tint(duration == selectedDuration ? .green : .secondary)
                    .disabled(!isEnabled)
                }
            }
        }
        .scrollIndicators(.hidden)
    }
}
