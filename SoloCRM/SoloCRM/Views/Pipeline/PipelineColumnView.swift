import SwiftUI
import SwiftData
import UniformTypeIdentifiers

struct PipelineColumnView: View {
    let stage: DealStage
    let deals: [Deal]
    let onDropDeal: (Deal, DealStage) -> Void

    private var totalValue: Decimal {
        deals.reduce(0) { $0 + $1.value }
    }

    var body: some View {
        VStack(spacing: 8) {
            columnHeader

            LazyVStack(spacing: 8) {
                ForEach(deals) { deal in
                    DealCardView(deal: deal)
                        .draggable(deal.id.uuidString) {
                            DealCardView(deal: deal)
                                .onAppear {
                                    draggedDealRef = deal
                                }
                        }
                        .onDrop(of: [.text], isTargeted: nil) { providers in
                            handleDrop(providers)
                        }
                }
            }
        }
        .frame(width: 280)
    }

    private var columnHeader: some View {
        VStack(spacing: 4) {
            HStack {
                Image(systemName: stage.icon)
                    .foregroundStyle(colorForStage(stage))
                Text(stage.rawValue)
                    .font(.subheadline.weight(.semibold))
                Spacer()
                Text("\(deals.count)")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(colorForStage(stage).opacity(0.15), in: Capsule())
                    .foregroundStyle(colorForStage(stage))
            }

            if !deals.isEmpty {
                HStack {
                    Text(totalValue, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                }
            }
        }
        .padding(.horizontal, 8)
    }

    private func handleDrop(_ providers: [NSItemProvider]) -> Bool {
        guard let provider = providers.first else { return false }
        provider.loadItem(forTypeIdentifier: "public.text", options: nil) { data, _ in
            guard let data = data as? Data,
                  let idString = String(data: data, encoding: .utf8),
                  let uuid = UUID(uuidString: idString) else { return }
            if let deal = deals.first(where: { $0.id == uuid }) {
                onDropDeal(deal, stage)
            }
        }
        return true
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

private var draggedDealRef: Deal?
