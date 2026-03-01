import SwiftUI

struct DisplayNameView: View {
    @Environment(AppViewModel.self) private var appVM
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Your name", text: $name)
                        .textContentType(.name)
                        .autocorrectionDisabled()
                } header: {
                    Text("Your Display Name")
                } footer: {
                    Text("This name is shown in the group chat and on photos you share.")
                }
            }
            .navigationTitle("Welcome to PAC 2026!")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        appVM.saveDisplayName(name)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Skip") { dismiss() }
                }
            }
            .onAppear {
                name = appVM.displayName
            }
        }
    }
}

struct SettingsView: View {
    @Environment(AppViewModel.self) private var appVM
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Your name", text: $name)
                        .textContentType(.name)
                        .autocorrectionDisabled()
                } header: {
                    Text("Display Name")
                } footer: {
                    Text("Shown in the group chat and on photos you share.")
                }

                Section("Notifications") {
                    Text("You'll receive alerts 15 minutes before your favorited performances.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Button(role: .destructive) {
                        NotificationService.shared.cancelAllNotifications()
                    } label: {
                        Label("Cancel All Reminders", systemImage: "bell.slash")
                    }
                }

                Section("Competition") {
                    LabeledContent("Venue", value: "Sioux City Orpheum")
                    LabeledContent("Dates", value: "March 6–8, 2026")
                }
            }
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        appVM.saveDisplayName(name)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .onAppear {
                name = appVM.displayName
            }
        }
    }
}
