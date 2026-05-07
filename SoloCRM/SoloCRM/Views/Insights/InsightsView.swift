import SwiftUI
import SwiftData
import Charts

struct InsightsView: View {
    @Query(filter: #Predicate<Deal> { $0.stageRaw == "Won" })
    private var wonDeals: [Deal]

    @Query(filter: #Predicate<Deal> { $0.stageRaw == "Lost" })
    private var lostDeals: [Deal]

    @Query private var allDeals: [Deal]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    summaryCards
                    revenueChart
                    pipelineBreakdown
                    winRateCard
                }
                .padding()
            }
            .frame(maxWidth: 720)
            .frame(maxWidth: .infinity)
            .navigationTitle("Insights")
        }
    }

    private var summaryCards: some View {
        HStack(spacing: 12) {
            MetricCard(
                title: "Total Revenue",
                value: totalRevenue.formatted(.currency(code: Locale.current.currency?.identifier ?? "USD")),
                icon: "dollarsign.circle.fill",
                color: .green
            )
            MetricCard(
                title: "Win Rate",
                value: "\(winRate)%",
                icon: "chart.pie.fill",
                color: .blue
            )
        }
    }

    private var totalRevenue: Decimal {
        wonDeals.reduce(0) { $0 + $1.value }
    }

    private var winRate: Int {
        let total = wonDeals.count + lostDeals.count
        guard total > 0 else { return 0 }
        return Int(Double(wonDeals.count) / Double(total) * 100)
    }

    private var revenueChart: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Monthly Revenue")
                .font(.headline)

            let monthlyData = monthlyRevenueData
            if monthlyData.isEmpty {
                Text("No revenue data yet")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, minHeight: 200)
            } else {
                Chart(monthlyData) { item in
                    BarMark(
                        x: .value("Month", item.month),
                        y: .value("Revenue", item.revenue)
                    )
                    .foregroundStyle(.green.gradient)
                }
                .frame(height: 200)
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
    }

    private var pipelineBreakdown: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Pipeline Breakdown")
                .font(.headline)

            let stageData = pipelineData
            if stageData.isEmpty {
                Text("No deals in pipeline")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                ForEach(stageData) { item in
                    HStack {
                        Circle()
                            .fill(item.color)
                            .frame(width: 10, height: 10)
                        Text(item.stage)
                            .font(.subheadline)
                        Spacer()
                        Text("\(item.count) deals")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(item.value, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                            .font(.caption.weight(.medium))
                    }
                }
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
    }

    private var winRateCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Deal Outcomes")
                .font(.headline)

            HStack(spacing: 20) {
                VStack {
                    Text("\(wonDeals.count)")
                        .font(.title.weight(.bold))
                        .foregroundStyle(.green)
                    Text("Won")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)

                VStack {
                    Text("\(lostDeals.count)")
                        .font(.title.weight(.bold))
                        .foregroundStyle(.red)
                    Text("Lost")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
    }

    private var monthlyRevenueData: [MonthlyRevenue] {
        let calendar = Calendar.current
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM yyyy"

        var data: [String: Decimal] = [:]
        for deal in wonDeals {
            let key = formatter.string(from: deal.updatedAt)
            data[key, default: 0] += deal.value
        }

        return data.map { MonthlyRevenue(month: $0.key, revenue: NSDecimalNumber(decimal: $0.value).doubleValue) }
            .sorted { $0.month < $1.month }
    }

    private var pipelineData: [PipelineBreakdown] {
        DealStage.activeCases.compactMap { stage in
            let stageDeals = allDeals.filter { $0.stage == stage }
            guard !stageDeals.isEmpty else { return nil }
            return PipelineBreakdown(
                stage: stage.rawValue,
                count: stageDeals.count,
                value: stageDeals.reduce(0) { $0 + $1.value },
                color: colorForStage(stage)
            )
        }
    }

    private func colorForStage(_ stage: DealStage) -> Color {
        switch stage {
        case .lead: return .blue
        case .contacted: return .orange
        case .proposal: return .purple
        case .negotiation: return .yellow
        case .won: return .green
        case .lost: return .red
        }
    }
}

struct MonthlyRevenue: Identifiable {
    let id = UUID()
    let month: String
    let revenue: Double
}

struct PipelineBreakdown: Identifiable {
    let id = UUID()
    let stage: String
    let count: Int
    let value: Decimal
    let color: Color
}
