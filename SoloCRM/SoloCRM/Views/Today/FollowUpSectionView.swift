import SwiftUI
import SwiftData

struct FollowUpSectionView: View {
    let title: String
    let icon: String
    let color: Color
    let followUps: [FollowUp]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: icon)
                .font(.headline)
                .foregroundStyle(color)

            LazyVStack(spacing: 8) {
                ForEach(followUps) { followUp in
                    FollowUpRow(followUp: followUp)
                }
            }
        }
    }
}

struct FollowUpRow: View {
    @Environment(\.modelContext) private var modelContext
    let followUp: FollowUp

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: followUp.type.icon)
                .font(.title3)
                .foregroundStyle(.secondary)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: 2) {
                Text(followUp.note)
                    .font(.subheadline.weight(.medium))
                    .lineLimit(2)

                if let contact = followUp.contact {
                    Text(contact.fullName)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                } else if let deal = followUp.deal {
                    Text(deal.title)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text(followUp.dueDate, style: .date)
                    .font(.caption2)
                    .foregroundStyle(followUp.dueDate < Date() ? .red : .secondary)

                Button(action: completeFollowUp) {
                    Image(systemName: "checkmark.circle")
                        .foregroundStyle(.green)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(10)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10))
    }

    private func completeFollowUp() {
        followUp.isCompleted = true
        NotificationManager.shared.cancelReminder(id: followUp.id)
    }
}
