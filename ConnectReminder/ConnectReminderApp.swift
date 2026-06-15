import SwiftUI

@main
struct ConnectReminderApp: App {
    @State private var state = AppState()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(state)
        }
    }
}
