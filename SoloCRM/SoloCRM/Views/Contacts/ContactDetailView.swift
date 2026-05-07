import SwiftUI
import SwiftData

struct ContactDetailView: View {
    @Environment(\.modelContext) private var modelContext
    let contact: Contact

    @State private var showingAddDeal = false
    @State private var showingAddFollowUp = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                contactHeader
                quickActions
                dealsSection
                activitiesSection
            }
            .padding()
        }
        .frame(maxWidth: 720)
        .frame(maxWidth: .infinity)
        .navigationTitle(contact.fullName)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .primaryAction) {
                Button(action: { showingAddDeal = true }) {
                    Image(systemName: "plus.square")
                }
                Button(action: { showingAddFollowUp = true }) {
                    Image(systemName: "bell.badge")
                }
            }
        }
        .sheet(isPresented: $showingAddDeal) {
            AddDealView(contact: contact)
        }
    }

    private var contactHeader: some View {
        VStack(spacing: 8) {
            Circle()
                .fill(Color.accentColor.gradient)
                .frame(width: 64, height: 64)
                .overlay {
                    Text(contact.firstName.prefix(1) + (contact.lastName.isEmpty ? "" : contact.lastName.prefix(1)))
                        .font(.title2.weight(.bold))
                        .foregroundStyle(.white)
                }

            Text(contact.fullName)
                .font(.title2.weight(.bold))

            if !contact.company.isEmpty {
                Text(contact.company)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var quickActions: some View {
        HStack(spacing: 20) {
            if !contact.phone.isEmpty {
                Button(action: { dialPhone(contact.phone) }) {
                    VStack(spacing: 4) {
                        Image(systemName: "phone.fill")
                            .font(.title3)
                        Text("Call")
                            .font(.caption2)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(.green.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
                    .foregroundStyle(.green)
                }
            }

            if !contact.email.isEmpty {
                Button(action: { sendEmail(contact.email) }) {
                    VStack(spacing: 4) {
                        Image(systemName: "envelope.fill")
                            .font(.title3)
                        Text("Email")
                            .font(.caption2)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
                    .foregroundStyle(.blue)
                }
            }

            if !contact.notes.isEmpty {
                VStack(spacing: 4) {
                    Image(systemName: "note.text")
                        .font(.title3)
                    Text("Notes")
                        .font(.caption2)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(.orange.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
                .foregroundStyle(.orange)
            }
        }
    }

    private var dealsSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Deals")
                .font(.headline)

            if contact.deals.isEmpty {
                Text("No deals yet")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                ForEach(contact.deals) { deal in
                    HStack {
                        Image(systemName: deal.stage.icon)
                            .foregroundStyle(colorForStage(deal.stage))

                        VStack(alignment: .leading) {
                            Text(deal.title)
                                .font(.subheadline.weight(.medium))
                            Text(deal.stage.rawValue)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Text(deal.value, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                            .font(.caption.weight(.medium))
                            .foregroundStyle(.green)
                    }
                    .padding(8)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8))
                }
            }
        }
    }

    private var activitiesSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Activity")
                .font(.headline)

            if contact.activities.isEmpty {
                Text("No activity recorded")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                ForEach(contact.activities) { activity in
                    HStack {
                        Image(systemName: activityTypeIcon(activity.type))
                            .foregroundStyle(.secondary)
                        Text(activity.note)
                            .font(.subheadline)
                            .lineLimit(2)
                        Spacer()
                        Text(activity.date, style: .date)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    .padding(8)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8))
                }
            }
        }
    }

    private func dialPhone(_ phone: String) {
        let cleaned = phone.components(separatedBy: .whitespacesAndNewlines).joined()
        if let url = URL(string: "tel://\(cleaned)") {
            UIApplication.shared.open(url)
        }
    }

    private func sendEmail(_ email: String) {
        if let url = URL(string: "mailto:\(email)") {
            UIApplication.shared.open(url)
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

    private func activityTypeIcon(_ type: ActivityType) -> String {
        switch type {
        case .call: return "phone"
        case .email: return "envelope"
        case .meeting: return "calendar"
        case .note: return "pencil"
        case .dealWon: return "checkmark.circle"
        case .dealLost: return "xmark.circle"
        }
    }
}
