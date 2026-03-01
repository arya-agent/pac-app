import Foundation
import Observation

@Observable
final class AppViewModel {
    var favorites: Set<String> = []
    var displayName: String = ""
    var hasSetDisplayName: Bool = false

    private let favoritesKey = "pac_favorites"
    private let displayNameKey = "pac_displayName"

    init() {
        loadFavorites()
        loadDisplayName()
    }

    // MARK: - Favorites

    func toggleFavorite(_ performance: Performance) {
        if favorites.contains(performance.id) {
            favorites.remove(performance.id)
            NotificationService.shared.cancelNotification(for: performance)
        } else {
            favorites.insert(performance.id)
            NotificationService.shared.scheduleNotification(for: performance)
        }
        saveFavorites()
    }

    func isFavorite(_ performance: Performance) -> Bool {
        favorites.contains(performance.id)
    }

    var favoritePerformances: [Performance] {
        ScheduleData.allPerformances
            .filter { favorites.contains($0.id) }
            .sorted { $0.time < $1.time }
    }

    // MARK: - Display Name

    func saveDisplayName(_ name: String) {
        let trimmed = name.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        displayName = trimmed
        hasSetDisplayName = true
        UserDefaults.standard.set(trimmed, forKey: displayNameKey)
    }

    // MARK: - Persistence

    private func loadFavorites() {
        let saved = UserDefaults.standard.array(forKey: favoritesKey) as? [String] ?? []
        favorites = Set(saved)
    }

    private func saveFavorites() {
        UserDefaults.standard.set(Array(favorites), forKey: favoritesKey)
    }

    private func loadDisplayName() {
        if let name = UserDefaults.standard.string(forKey: displayNameKey), !name.isEmpty {
            displayName = name
            hasSetDisplayName = true
        }
    }
}
