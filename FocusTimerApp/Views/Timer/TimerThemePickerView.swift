import SwiftUI

struct TimerThemePickerView: View {
    @Binding var selectedTheme: TimerTheme

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("Color Theme", systemImage: "paintpalette.fill")
                .font(.headline)

            ScrollView(.horizontal) {
                HStack(spacing: 8) {
                    ForEach(TimerTheme.allCases) { theme in
                        themeButton(theme)
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 8))
    }

    private func themeButton(_ theme: TimerTheme) -> some View {
        let isSelected = theme == selectedTheme
        let iconName = isSelected ? "checkmark.circle.fill" : theme.systemImage
        let foregroundColor = isSelected ? theme.primaryColor : Color.primary
        let backgroundColor = isSelected ? theme.primaryColor.opacity(0.16) : Color.primary.opacity(0.06)
        let strokeColor = isSelected ? theme.primaryColor : Color.primary.opacity(0.12)

        return Button {
            selectedTheme = theme
        } label: {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: -6) {
                    swatch(theme.primaryColor)
                    swatch(theme.secondaryColor)
                    swatch(theme.tertiaryColor)
                }

                Label(theme.title, systemImage: iconName)
                    .font(.callout)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .frame(width: 126, alignment: .leading)
            .frame(minHeight: 86, alignment: .leading)
        }
        .buttonStyle(.plain)
        .foregroundStyle(foregroundColor)
        .background {
            RoundedRectangle(cornerRadius: 8)
                .fill(backgroundColor)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(strokeColor, lineWidth: 1)
        }
        .accessibilityValue(isSelected ? "Selected" : "")
        .accessibilityHint("Applies the \(theme.title) color theme")
    }

    private func swatch(_ color: Color) -> some View {
        Circle()
            .fill(color)
            .frame(width: 22, height: 22)
            .overlay {
                Circle()
                    .stroke(.white.opacity(0.8), lineWidth: 1)
            }
    }
}

#Preview {
    TimerThemePickerView(selectedTheme: .constant(.forest))
}
