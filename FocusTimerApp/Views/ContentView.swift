import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab = .timer

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                TimerView()
                    .navigationTitle("Focus Blocks")
            }
            .tabItem {
                Label("Timer", systemImage: "timer")
            }
            .tag(AppTab.timer)

            NavigationStack {
                ReportView()
                    .navigationTitle("Report")
            }
            .tabItem {
                Label("Report", systemImage: "chart.bar")
            }
            .tag(AppTab.report)

            NavigationStack {
                HistoryView()
                    .navigationTitle("History")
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
