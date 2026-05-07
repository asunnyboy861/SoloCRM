import SwiftUI
import SwiftData

struct AddDealView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var valueText = ""
    @State private var selectedStage: DealStage = .lead
    @State private var notes = ""
    @State private var selectedContact: Contact?

    @Query(sort: \Contact.firstName) private var contacts: [Contact]

    init(contact: Contact? = nil) {
        _selectedContact = State(initialValue: contact)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Deal Info") {
                    TextField("Title", text: $title)
                    TextField("Value", text: $valueText)
                        .keyboardType(.decimalPad)
                    Picker("Stage", selection: $selectedStage) {
                        ForEach(DealStage.allCases) { stage in
                            Label(stage.rawValue, systemImage: stage.icon).tag(stage)
                        }
                    }
                }

                Section("Contact") {
                    Picker("Contact", selection: $selectedContact) {
                        Text("None").tag(nil as Contact?)
                        ForEach(contacts) { contact in
                            Text(contact.fullName).tag(contact as Contact?)
                        }
                    }
                }

                Section("Notes") {
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("New Deal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveDeal()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }

    private func saveDeal() {
        let value = Decimal(string: valueText) ?? 0
        let deal = Deal(title: title, value: value, stage: selectedStage, contact: selectedContact, notes: notes)
        modelContext.insert(deal)
        dismiss()
    }
}
