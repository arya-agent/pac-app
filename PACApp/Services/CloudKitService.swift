import Foundation
import UIKit

// Local-storage implementation — no CloudKit entitlement required.
// Messages and photos persist via UserDefaults / Documents directory.
// Swap this file for a real CloudKit implementation when a paid developer
// account + iCloud container are available.

final class CloudKitService {
    static let shared = CloudKitService()
    private init() {}

    // MARK: - Messages

    private let messagesKey = "pac_messages_v1"

    func fetchMessages() async throws -> [Message] {
        try await Task.detached(priority: .userInitiated) {
            guard let data = UserDefaults.standard.data(forKey: self.messagesKey),
                  let stored = try? JSONDecoder().decode([StoredMessage].self, from: data)
            else { return Self.seedMessages }
            return stored.map { $0.toMessage() }
        }.value
    }

    func saveMessage(_ message: Message) async throws {
        try await Task.detached(priority: .userInitiated) {
            var stored = self.loadStoredMessages()
            stored.append(StoredMessage(from: message))
            if let data = try? JSONEncoder().encode(stored) {
                UserDefaults.standard.set(data, forKey: self.messagesKey)
            }
        }.value
    }

    private func loadStoredMessages() -> [StoredMessage] {
        guard let data = UserDefaults.standard.data(forKey: messagesKey),
              let stored = try? JSONDecoder().decode([StoredMessage].self, from: data)
        else { return [] }
        return stored
    }

    // MARK: - Photos

    private let photosMetaKey = "pac_photos_meta_v1"
    private var photosDir: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("pac_photos", isDirectory: true)
    }

    func fetchPhotos() async throws -> [SharedPhoto] {
        try FileManager.default.createDirectory(at: photosDir, withIntermediateDirectories: true)
        return try await Task.detached(priority: .userInitiated) {
            guard let data = UserDefaults.standard.data(forKey: self.photosMetaKey),
                  let metas = try? JSONDecoder().decode([PhotoMeta].self, from: data)
            else { return [] }
            return metas.compactMap { meta -> SharedPhoto? in
                let url = self.photosDir.appendingPathComponent(meta.filename)
                guard let data = try? Data(contentsOf: url),
                      let image = UIImage(data: data) else { return nil }
                return SharedPhoto(id: meta.id,
                                   authorName: meta.authorName,
                                   caption: meta.caption,
                                   timestamp: meta.timestamp,
                                   image: image,
                                   isLoading: false)
            }
        }.value
    }

    func savePhoto(_ photo: SharedPhoto, image: UIImage) async throws {
        try FileManager.default.createDirectory(at: photosDir, withIntermediateDirectories: true)
        try await Task.detached(priority: .userInitiated) {
            let filename = photo.id + ".jpg"
            let url = self.photosDir.appendingPathComponent(filename)
            if let data = image.jpegData(compressionQuality: 0.75) {
                try data.write(to: url)
            }
            var metas = self.loadPhotoMetas()
            metas.insert(PhotoMeta(id: photo.id,
                                   authorName: photo.authorName,
                                   caption: photo.caption,
                                   timestamp: photo.timestamp,
                                   filename: filename), at: 0)
            if let data = try? JSONEncoder().encode(metas) {
                UserDefaults.standard.set(data, forKey: self.photosMetaKey)
            }
        }.value
    }

    private func loadPhotoMetas() -> [PhotoMeta] {
        guard let data = UserDefaults.standard.data(forKey: photosMetaKey),
              let metas = try? JSONDecoder().decode([PhotoMeta].self, from: data)
        else { return [] }
        return metas
    }

    // MARK: - Seed data

    private static var seedMessages: [Message] {
        [
            Message(id: "seed1", authorName: "PAC Staff",
                    text: "Welcome to PAC 2026 at Sioux City Orpheum! Good luck to all dancers! 🌟",
                    timestamp: Date().addingTimeInterval(-7200)),
            Message(id: "seed2", authorName: "Dance Fan",
                    text: "So excited for this weekend! 🎉",
                    timestamp: Date().addingTimeInterval(-3600)),
        ]
    }
}

// MARK: - Codable helpers

private struct StoredMessage: Codable {
    let id: String
    let authorName: String
    let text: String
    let timestamp: Date

    init(from m: Message) {
        id = m.id; authorName = m.authorName; text = m.text; timestamp = m.timestamp
    }
    func toMessage() -> Message {
        Message(id: id, authorName: authorName, text: text, timestamp: timestamp)
    }
}

private struct PhotoMeta: Codable {
    let id: String
    let authorName: String
    let caption: String
    let timestamp: Date
    let filename: String
}
