import SwiftData
import Foundation

@Model
final class Activity {
    @Attribute(.unique) var id: UUID
    var typeRaw: String
    var note: String
    var date: Date

    @Relationship(deleteRule: .nullify) var contact: Contact?

    var type: ActivityType {
        get { ActivityType(rawValue: typeRaw) ?? .note }
        set { typeRaw = newValue.rawValue }
    }

    init(type: ActivityType, note: String, contact: Contact? = nil) {
        self.id = UUID()
        self.typeRaw = type.rawValue
        self.note = note
        self.date = Date()
        self.contact = contact
    }
}

enum ActivityType: String, Codable {
    case call = "Call"
    case email = "Email"
    case meeting = "Meeting"
    case note = "Note"
    case dealWon = "Deal Won"
    case dealLost = "Deal Lost"
}
