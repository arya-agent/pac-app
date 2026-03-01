import Foundation
import UIKit
import Observation

@Observable
final class PhotosViewModel {
    var photos: [SharedPhoto] = []
    var isLoading = false
    var errorMessage: String?
    var cloudKitAvailable = true

    init() {
        Task { await fetchPhotos() }
    }

    @MainActor
    func fetchPhotos() async {
        isLoading = true
        do {
            let fetched = try await CloudKitService.shared.fetchPhotos()
            photos = fetched
            cloudKitAvailable = true
        } catch {
            cloudKitAvailable = false
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    @MainActor
    func upload(image: UIImage, caption: String, authorName: String) async {
        var placeholder = SharedPhoto(
            id: UUID().uuidString,
            authorName: authorName,
            caption: caption,
            timestamp: Date(),
            image: image,
            isLoading: true
        )
        photos.insert(placeholder, at: 0)
        let placeholderId = placeholder.id

        if cloudKitAvailable {
            do {
                try await CloudKitService.shared.savePhoto(placeholder, image: image)
            } catch {
                print("CloudKit photo upload failed: \(error)")
            }
        }

        if let idx = photos.firstIndex(where: { $0.id == placeholderId }) {
            placeholder = SharedPhoto(
                id: placeholder.id,
                authorName: placeholder.authorName,
                caption: placeholder.caption,
                timestamp: placeholder.timestamp,
                image: image,
                isLoading: false
            )
            photos[idx] = placeholder
        }
    }
}
