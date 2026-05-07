import SwiftData
import Foundation

@Model
final class Deal {
    @Attribute(.unique) var id: UUID
    var title: String
    var value: Decimal
    var stageRaw: String
    var notes: String
    var createdAt: Date
    var updatedAt: Date
    var expectedCloseDate: Date?

    @Relationship(deleteRule: .nullify) var contact: Contact?
    @Relationship(deleteRule: .cascade) var followUps: [FollowUp]

    var stage: DealStage {
        get { DealStage(rawValue: stageRaw) ?? .lead }
        set { stageRaw = newValue.rawValue }
    }

    init(title: String, value: Decimal = 0, stage: DealStage = .lead,
         contact: Contact? = nil, notes: String = "") {
        self.id = UUID()
        self.title = title
        self.value = value
        self.stageRaw = stage.rawValue
        self.contact = contact
        self.notes = notes
        self.createdAt = Date()
        self.updatedAt = Date()
        self.followUps = []
    }
}

enum DealStage: String, Codable, CaseIterable, Identifiable {
    case lead = "Lead"
    case contacted = "Contacted"
    case proposal = "Proposal"
    case negotiation = "Negotiation"
    case won = "Won"
    case lost = "Lost"

    var id: String { rawValue }

    var color: String {
        switch self {
        case .lead: return "blue"
        case .contacted: return "orange"
        case .proposal: return "purple"
        case .negotiation: return "yellow"
        case .won: return "green"
        case .lost: return "red"
        }
    }

    var icon: String {
        switch self {
        case .lead: return "person.badge.plus"
        case .contacted: return "phone.connection"
        case .proposal: return "doc.text"
        case .negotiation: return "handshake"
        case .won: return "checkmark.circle.fill"
        case .lost: return "xmark.circle.fill"
        }
    }

    static var activeCases: [DealStage] {
        [.lead, .contacted, .proposal, .negotiation]
    }
}
