import SwiftUI

struct DurationPresetPickerView: View {
    let selectedDuration: DurationPreset
    let isEnabled: Bool
    let selectDuration: (DurationPreset) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Label("Block Length", systemImage: "slider.horizontal.3")
                    .font(.headline)

                Spacer()

                if !isEnabled {
                    Text("Locked while active")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }
            }

            ScrollView(.horizontal) {
                HStack(spacing: 8) {
                    ForEach(DurationPreset.allCases) { duration in
                        durationButton(duration)
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 8))
    }

    private func durationButton(_ duration: DurationPreset) -> some View {
        let isSelected = duration == selectedDuration

        return Button {
            selectDuration(duration)
        } label: {
            Label(duration.title, systemImage: isSelected ? "checkmark.circle.fill" : "circle")
                .font(.callout)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .frame(minHeight: 44)
        }
        .buttonStyle(.plain)
        .foregroundStyle(isSelected ? .white : .primary)
        .background {
            Capsule()
                .fill(isSelected ? Color.teal : Color.primary.opacity(0.06))
        }
        .overlay {
            Capsule()
                .stroke(isSelected ? Color.clear : Color.primary.opacity(0.12), lineWidth: 1)
        }
        .disabled(!isEnabled)
        .opacity(isEnabled ? 1 : 0.56)
        .accessibilityValue(isSelected ? "Selected" : "")
        .accessibilityHint(isEnabled ? "Selects \(duration.title) focus blocks" : "Stop the current timer before changing block length")
    }
}
