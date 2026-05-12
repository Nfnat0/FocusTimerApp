import SwiftUI

struct WatchDurationPickerView: View {
    let selectedDuration: DurationPreset
    let isEnabled: Bool
    let selectDuration: (DurationPreset) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Block")
                .font(.caption)
                .foregroundStyle(.secondary)

            ScrollView(.horizontal) {
                HStack(spacing: 6) {
                    ForEach(DurationPreset.allCases) { duration in
                        durationButton(duration)
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
    }

    private func durationButton(_ duration: DurationPreset) -> some View {
        let isSelected = duration == selectedDuration

        return Button {
            selectDuration(duration)
        } label: {
            Label(duration.title, systemImage: isSelected ? "checkmark.circle.fill" : "circle")
                .font(.caption)
        }
        .buttonStyle(.bordered)
        .tint(isSelected ? .teal : .secondary)
        .disabled(!isEnabled)
        .accessibilityValue(isSelected ? "Selected" : "")
    }
}
