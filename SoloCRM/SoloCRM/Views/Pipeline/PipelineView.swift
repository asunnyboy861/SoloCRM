import SwiftUI
import SwiftData

struct PipelineView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Deal.createdAt) private var allDeals: [Deal]
    @State private var showingAddDeal = false
    @State private var draggedDeal: Deal?

    var activeDeals: [Deal] {
        allDeals.filter { $0.stage != .won && $0.stage != .lost }
    }

    var closedDeals: [Deal] {
        allDeals.filter { $0.stage == .won || $0.stage == .lost }
    }

    var body: some View {
        NavigationStack {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 12) {
                    ForEach(DealStage.activeCases) { stage in
                        PipelineColumnView(
                            stage: stage,
                            deals: activeDeals.filter { $0.stage == stage },
                            onDropDeal: { deal, targetStage in
                                moveDeal(deal, to: targetStage)
                            }
                        )
                    }
                }
                .padding(.horizontal)
            }
            .navigationTitle("Pipeline")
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

    private func moveDeal(_ deal: Deal, to stage: DealStage) {
        deal.stage = stage
        deal.updatedAt = Date()
    }
}
