import SwiftUI
import SwiftData

struct SummaryCardsView: View {
    let wonDeals: [Deal]

    private var monthRevenue: Decimal {
        let calendar = Calendar.current
        let now = Date()
        return wonDeals
            .filter { calendar.isDate($0.updatedAt, equalTo: now, toGranularity: .month) }
            .reduce(0) { $0 + $1.value }
    }

    private var activeDealCount: Int {
        wonDeals.count
    }

    var body: some View {
        HStack(spacing: 12) {
            MetricCard(
                title: "This Month",
                value: monthRevenue.formatted(.currency(code: Locale.current.currency?.identifier ?? "USD")),
                icon: "dollarsign.circle.fill",
                color: .green
            )

            MetricCard(
                title: "Won Deals",
                value: "\(activeDealCount)",
                icon: "briefcase.fill",
                color: .blue
            )
        }
    }
}
