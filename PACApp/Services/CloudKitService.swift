import Foundation
import CloudKit
import UIKit

final class CloudKitService {
    static let shared = CloudKitService()

    private let container: CKContainer
    private let db: CKDatabase

    private init() {
        container = CKContainer(identifier: "iCloud.com.precisionarts.PACApp")
        db = container.publicCloudDatabase
    }

    // MARK: - Messages

    func fetchMessages() async throws -> [Message] {
        let pred = NSPredicate(value: true)
        let query = CKQuery(recordType: "Message", predicate: pred)
        query.sortDescriptors = [NSSortDescriptor(key: "timestamp", ascending: true)]

        let result = try await db.records(matching: query, desiredKeys: ["authorName", "text", "timestamp"])
        return result.matchResults.compactMap { (_, recordResult) -> Message? in
            guard let record = try? recordResult.get() else { return nil }
            return Message(
                id: record.recordID.recordName,
                authorName: record["authorName"] as? String ?? "Unknown",
                text: record["text"] as? String ?? "",
                timestamp: record["timestamp"] as? Date ?? Date()
            )
        }
    }

    func saveMessage(_ message: Message) async throws {
        let record = CKRecord(recordType: "Message")
        record["authorName"] = message.authorName as CKRecordValue
        record["text"] = message.text as CKRecordValue
        record["timestamp"] = message.timestamp as CKRecordValue
        try await db.save(record)
    }

    // MARK: - Photos

    func fetchPhotos() async throws -> [SharedPhoto] {
        let pred = NSPredicate(value: true)
        let query = CKQuery(recordType: "SharedPhoto", predicate: pred)
        query.sortDescriptors = [NSSortDescriptor(key: "timestamp", ascending: false)]

        let result = try await db.records(matching: query,
                                          desiredKeys: ["authorName", "caption", "timestamp", "image"])
        return result.matchResults.compactMap { (_, recordResult) -> SharedPhoto? in
            guard let record = try? recordResult.get() else { return nil }

            var image: UIImage?
            if let asset = record["image"] as? CKAsset,
               let url = asset.fileURL,
               let data = try? Data(contentsOf: url) {
                image = UIImage(data: data)
            }

            return SharedPhoto(
                id: record.recordID.recordName,
                authorName: record["authorName"] as? String ?? "Unknown",
                caption: record["caption"] as? String ?? "",
                timestamp: record["timestamp"] as? Date ?? Date(),
                image: image
            )
        }
    }

    func savePhoto(_ photo: SharedPhoto, image: UIImage) async throws {
        let record = CKRecord(recordType: "SharedPhoto")
        record["authorName"] = photo.authorName as CKRecordValue
        record["caption"] = photo.caption as CKRecordValue
        record["timestamp"] = photo.timestamp as CKRecordValue

        if let data = image.jpegData(compressionQuality: 0.75) {
            let tempURL = FileManager.default.temporaryDirectory
                .appendingPathComponent(UUID().uuidString + ".jpg")
            try data.write(to: tempURL)
            record["image"] = CKAsset(fileURL: tempURL)
        }

        try await db.save(record)
    }
}
