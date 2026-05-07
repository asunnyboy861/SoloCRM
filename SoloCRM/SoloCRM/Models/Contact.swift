import SwiftData
import Foundation

@Model
final class Contact {
    @Attribute(.unique) var id: UUID
    var firstName: String
    var lastName: String
    var company: String
    var email: String
    var phone: String
    var notes: String
    var tags: [String]
    var createdAt: Date
    var updatedAt: Date

    @Relationship(deleteRule: .cascade, inverse: \Deal.contact)
    var deals: [Deal]

    @Relationship(deleteRule: .cascade)
    var activities: [Activity]

    var fullName: String {
        "\(firstName) \(lastName)".trimmingCharacters(in: .whitespaces)
    }

    init(firstName: String, lastName: String = "", company: String = "",
         email: String = "", phone: String = "", notes: String = "",
         tags: [String] = []) {
        self.id = UUID()
        self.firstName = firstName
        self.lastName = lastName
        self.company = company
        self.email = email
        self.phone = phone
        self.notes = notes
        self.tags = tags
        self.createdAt = Date()
        self.updatedAt = Date()
        self.deals = []
        self.activities = []
    }
}
