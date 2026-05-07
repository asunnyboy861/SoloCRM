import SwiftUI
import SwiftData

@main
struct SoloCRMApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Contact.self, Deal.self, FollowUp.self, Activity.self])
    }
}
