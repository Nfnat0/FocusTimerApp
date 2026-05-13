import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab = .timer

    var body: some View {
        VStack(spacing: 0) {
            Group {
                switch selectedTab {
                case .timer:
                    NavigationStack {
                        TimerView()
                            .navigationTitle("Focus Blocks")
                            .navigationBarTitleDisplayMode(.inline)
                    }
                case .report:
                    NavigationStack {
                        ReportView()
                            .navigationTitle("Report")
                            .navigationBarTitleDisplayMode(.inline)
                    }
                case .history:
                    NavigationStack {
                        HistoryView()
                            .navigationTitle("History")
                            .navigationBarTitleDisplayMode(.inline)
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipped()

            HStack(spacing: 0) {
                ForEach(AppTab.allCases) { tab in
                    Button {
                        selectedTab = tab
                    } label: {
                        VStack(spacing: 2) {
                            Image(systemName: tab.systemImage)
                                .font(.title3)

                            Text(tab.title)
                                .font(.caption2)
                                .fontWeight(.medium)
                        }
                        .foregroundStyle(selectedTab == tab ? .teal : .primary)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .contentShape(Rectangle())
                    .background {
                        if selectedTab == tab {
                            Capsule()
                                .fill(.thinMaterial)
                        }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(tab.title)
                    .accessibilityAddTraits(selectedTab == tab ? .isSelected : [])
                }
            }
            .padding(6)
            .background(.regularMaterial, in: Capsule())
            .padding(.horizontal, 28)
            .offset(y: 16)
            .ignoresSafeArea(.container, edges: .bottom)
        }
    }
}

#Preview {
    ContentView()
        .environment(FocusTimerAppModel())
}
