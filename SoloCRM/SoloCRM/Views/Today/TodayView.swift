import SwiftUI
import SwiftData

struct TodayView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<FollowUp> { !$0.isCompleted },
           sort: \FollowUp.dueDate)
    private var pendingFollowUps: [FollowUp]

    @Query(filter: #Predicate<Deal> { $0.stageRaw == "Won" })
    private var wonDeals: [Deal]

    @State private var showingAddDeal = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    SummaryCardsView(wonDeals: wonDeals)

                    if !overdueFollowUps.isEmpty {
                        FollowUpSectionView(
                            title: "Overdue",
                            icon: "exclamationmark.triangle.fill",
                            color: .red,
                            followUps: overdueFollowUps
                        )
                    }

                    if !todayFollowUps.isEmpty {
                        FollowUpSectionView(
                            title: "Today",
                            icon: "sun.max.fill",
                            color: .orange,
                            followUps: todayFollowUps
                        )
                    }

                    if !upcomingFollowUps.isEmpty {
                        FollowUpSectionView(
                            title: "Upcoming",
                            icon: "calendar",
                            color: .blue,
                            followUps: upcomingFollowUps
                        )
                    }

                    if pendingFollowUps.isEmpty {
                        ContentUnavailableView(
                            "All Caught Up",
                            systemImage: "checkmark.circle",
                            description: Text("No pending follow-ups. Great job!")
                        )
                    }
                }
                .padding()
            }
            .navigationTitle("Today")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { showingAddDeal = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddDeal) {
                AddDealView()
            }
        }
    }

    private var overdueFollowUps: [FollowUp] {
        pendingFollowUps.filter { $0.dueDate < Date() && !Calendar.current.isDateInToday($0.dueDate) }
    }

    private var todayFollowUps: [FollowUp] {
        pendingFollowUps.filter { Calendar.current.isDateInToday($0.dueDate) }
    }

    private var upcomingFollowUps: [FollowUp] {
        pendingFollowUps.filter { $0.dueDate > Date() && !Calendar.current.isDateInToday($0.dueDate) }
    }
}
