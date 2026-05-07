import SwiftUI
import StoreKit

struct SettingsView: View {
    @State private var useCloudKit = false
    @State private var showingPaywall = false

    private let supportURL = "https://asunnyboy861.github.io/SoloCRM/support.html"
    private let privacyURL = "https://asunnyboy861.github.io/SoloCRM/privacy.html"
    private let termsURL = "https://asunnyboy861.github.io/SoloCRM/terms.html"

    var body: some View {
        NavigationStack {
            Form {
                Section("Premium") {
                    if PurchaseManager.shared.isPremium {
                        Label("Premium Active", systemImage: "checkmark.seal.fill")
                            .foregroundStyle(.green)
                    } else {
                        Button(action: { showingPaywall = true }) {
                            Label("Upgrade to Premium", systemImage: "crown.fill")
                                .foregroundStyle(.orange)
                        }
                    }
                }

                Section("Sync") {
                    Toggle("Enable iCloud Sync", isOn: $useCloudKit)
                    Text("Sync your contacts and deals across all your devices")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Section("Support") {
                    Link(destination: URL(string: supportURL)!) {
                        Label("Support Page", systemImage: "questionmark.circle")
                    }
                    NavigationLink(destination: ContactSupportView()) {
                        Label("Contact Support", systemImage: "envelope")
                    }
                }

                Section("Legal") {
                    Link(destination: URL(string: privacyURL)!) {
                        Label("Privacy Policy", systemImage: "hand.raised")
                    }
                    Link(destination: URL(string: termsURL)!) {
                        Label("Terms of Use", systemImage: "doc.text")
                    }
                }

                Section("Account") {
                    Button("Restore Purchases") {
                        Task {
                            await PurchaseManager.shared.restorePurchases()
                        }
                    }
                }

                Section {
                    HStack {
                        Spacer()
                        Text("SoloCRM v1.0")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Spacer()
                    }
                }
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showingPaywall) {
                PaywallView()
            }
        }
    }
}

struct PaywallView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedProduct: Product?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    Image(systemName: "crown.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(.orange)

                    Text("Unlock SoloCRM Premium")
                        .font(.title.weight(.bold))

                    Text("Unlimited contacts, deals, insights, and more.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    let products = PurchaseManager.shared.products
                    if products.isEmpty {
                        ProgressView("Loading plans...")
                    } else {
                        ForEach(products, id: \.id) { product in
                            Button(action: { selectedProduct = product }) {
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(product.displayName)
                                            .font(.subheadline.weight(.semibold))
                                        Text(product.description)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                    Text(product.displayPrice)
                                        .font(.subheadline.weight(.bold))
                                }
                                .padding()
                                .background(
                                    selectedProduct?.id == product.id ?
                                    Color.accentColor.opacity(0.15) :
                                    Color(.systemGray6),
                                    in: RoundedRectangle(cornerRadius: 12)
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    Button(action: purchase) {
                        Text("Subscribe")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor, in: RoundedRectangle(cornerRadius: 12))
                            .foregroundStyle(.white)
                    }
                    .disabled(selectedProduct == nil)

                    Button("Restore Purchases") {
                        Task {
                            await PurchaseManager.shared.restorePurchases()
                            if PurchaseManager.shared.isPremium {
                                dismiss()
                            }
                        }
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)

                    Text("Auto-renews. Cancel anytime in Settings > Subscriptions.")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
            }
            .navigationTitle("Premium")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
        }
    }

    private func purchase() {
        guard let product = selectedProduct else { return }
        Task {
            let success = await PurchaseManager.shared.purchase(product)
            if success {
                dismiss()
            }
        }
    }
}
