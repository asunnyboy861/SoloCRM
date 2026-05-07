import SwiftData
import Foundation

@Model
final class FollowUp {
    @Attribute(.unique) var id: UUID
    var note: String
    var dueDate: Date
    var isCompleted: Bool
    var typeRaw: String
    var createdAt: Date

    @Relationship(deleteRule: .nullify) var deal: Deal?
    @Relationship(deleteRule: .nullify) var contact: Contact?

    var type: FollowUpType {
        get { FollowUpType(rawValue: typeRaw) ?? .call }
        set { typeRaw = newValue.rawValue }
    }

    init(note: String, dueDate: Date, type: FollowUpType = .call,
         deal: Deal? = nil, contact: Contact? = nil) {
        self.id = UUID()
        self.note = note
        self.dueDate = dueDate
        self.isCompleted = false
        self.typeRaw = type.rawValue
        self.createdAt = Date()
        self.deal = deal
        self.contact = contact
    }
}

enum FollowUpType: String, Codable, CaseIterable {
    case call = "Call"
    case email = "Email"
    case meeting = "Meeting"
    case message = "Message"
    case other = "Other"

    var icon: String {
        switch self {
        case .call: return "phone"
        case .email: return "envelope"
        case .meeting: return "calendar"
        case .message: return "bubble.left"
        case .other: return "pencil"
        }
    }
}
