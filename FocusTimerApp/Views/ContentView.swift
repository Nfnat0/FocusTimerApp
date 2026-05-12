import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab = .timer

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                TimerView()
                    .navigationTitle("Focus Blocks")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Label("Timer", systemImage: "timer")
            }
            .tag(AppTab.timer)

            NavigationStack {
                ReportView()
                    .navigationTitle("Report")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Label("Report", systemImage: "chart.bar")
            }
            .tag(AppTab.report)

            NavigationStack {
                HistoryView()
                    .navigationTitle("History")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Label("History", systemImage: "clock.arrow.circlepath")
            }
            .tag(AppTab.history)
        }
    }
}

#Preview {
    ContentView()
        .environment(FocusTimerAppModel())
}
