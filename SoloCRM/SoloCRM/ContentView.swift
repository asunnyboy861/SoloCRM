import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var selectedTab: Tab = .today

    enum Tab: String, CaseIterable {
        case today = "Today"
        case contacts = "Contacts"
        case pipeline = "Pipeline"
        case insights = "Insights"

        var icon: String {
            switch self {
            case .today: return "sun.max"
            case .contacts: return "person.2"
            case .pipeline: return "rectangle.3.group"
            case .insights: return "chart.bar"
            }
        }
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            TodayView()
                .tabItem { Label(Tab.today.rawValue, systemImage: Tab.today.icon) }
                .tag(Tab.today)

            ContactsView()
                .tabItem { Label(Tab.contacts.rawValue, systemImage: Tab.contacts.icon) }
                .tag(Tab.contacts)

            PipelineView()
                .tabItem { Label(Tab.pipeline.rawValue, systemImage: Tab.pipeline.icon) }
                .tag(Tab.pipeline)

            InsightsView()
                .tabItem { Label(Tab.insights.rawValue, systemImage: Tab.insights.icon) }
                .tag(Tab.insights)
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Contact.self, Deal.self, FollowUp.self, Activity.self], inMemory: true)
}
