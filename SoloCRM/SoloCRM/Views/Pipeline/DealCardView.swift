import SwiftUI

struct DealCardView: View {
    let deal: Deal

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(deal.title)
                .font(.subheadline.weight(.semibold))
                .lineLimit(1)

            if let contact = deal.contact {
                Label(contact.fullName, systemImage: "person")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            HStack {
                Text(deal.value, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.green)

                Spacer()

                if let nextFollowUp = deal.followUps.filter({ !$0.isCompleted }).sorted(by: { $0.dueDate < $1.dueDate }).first {
                    Label(nextFollowUp.dueDate.formatted(.dateTime.month().day()),
                          systemImage: nextFollowUp.type.icon)
                        .font(.caption2)
                        .foregroundStyle(.orange)
                }
            }
        }
        .padding(10)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
    }
}
