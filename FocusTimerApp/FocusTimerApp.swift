import SwiftUI

@main
struct FocusTimerApp: App {
    @State private var model = FocusTimerAppModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(model)
        }
    }
}
