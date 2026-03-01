import Foundation
import Observation

@Observable
final class MessagesViewModel {
    var messages: [Message] = []
    var isLoading = false
    var errorMessage: String?
    var cloudKitAvailable = true

    private var refreshTask: Task<Void, Never>?

    init() {
        Task { await fetchMessages() }
    }

    deinit {
        refreshTask?.cancel()
    }

    @MainActor
    func fetchMessages() async {
        isLoading = true
        do {
            let fetched = try await CloudKitService.shared.fetchMessages()
            messages = fetched
            cloudKitAvailable = true
        } catch {
            cloudKitAvailable = false
            errorMessage = error.localizedDescription
            if messages.isEmpty {
                messages = Self.demoMessages
            }
        }
        isLoading = false
    }

    @MainActor
    func send(text: String, authorName: String) async {
        let msg = Message(
            id: UUID().uuidString,
            authorName: authorName,
            text: text,
            timestamp: Date()
        )
        messages.append(msg)
        if cloudKitAvailable {
            do {
                try await CloudKitService.shared.saveMessage(msg)
            } catch {
                print("CloudKit save failed: \(error)")
            }
        }
    }

    private static var demoMessages: [Message] {
        [
            Message(id: "demo1", authorName: "PAC Staff",
                    text: "Welcome to PAC 2026 at Sioux City Orpheum! Good luck to all dancers!",
                    timestamp: Date().addingTimeInterval(-7200)),
            Message(id: "demo2", authorName: "A Dance Fan",
                    text: "So excited for this weekend! 🎉",
                    timestamp: Date().addingTimeInterval(-3600)),
        ]
    }
}
