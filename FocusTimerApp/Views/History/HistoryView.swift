import SwiftUI

struct HistoryView: View {
    @Environment(FocusTimerAppModel.self) private var model

    var body: some View {
        List {
            if model.historySessions.isEmpty {
                ContentUnavailableView(
                    "No Sessions Yet",
                    systemImage: "timer",
                    description: Text("Completed focus sessions will appear here.")
                )
            } else {
                ForEach(model.historySessions) { session in
                    HistoryRowView(session: session)
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background {
            LinearGradient(
                colors: [
                    .mint.opacity(0.1),
                    Color(.systemBackground)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        }
    }
}
