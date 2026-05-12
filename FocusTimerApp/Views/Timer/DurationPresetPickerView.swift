import SwiftUI

struct DurationPresetPickerView: View {
    let selectedDuration: DurationPreset
    let isEnabled: Bool
    let selectDuration: (DurationPreset) -> Void

    private let columns = [
        GridItem(.adaptive(minimum: 88), spacing: 10)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Block Length")
                .font(.headline)

            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(DurationPreset.allCases) { duration in
                    Button(duration.title) {
                        selectDuration(duration)
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.large)
                    .tint(duration == selectedDuration ? .green : .secondary)
                    .disabled(!isEnabled)
                    .accessibilityHint(isEnabled ? "Selects \(duration.title) focus blocks" : "Stop the current timer before changing block length")
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.background, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
