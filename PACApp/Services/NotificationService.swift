import Foundation
import UserNotifications

final class NotificationService {
    static let shared = NotificationService()

    private init() {}

    func requestPermission() async {
        do {
            let granted = try await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .sound, .badge])
            print("Notification permission granted: \(granted)")
        } catch {
            print("Notification permission error: \(error)")
        }
    }

    func scheduleNotification(for performance: Performance) {
        guard !performance.isEvent else { return }

        // Notify 15 minutes before
        let fireDate = performance.time.addingTimeInterval(-15 * 60)
        guard fireDate > Date() else { return }

        let content = UNMutableNotificationContent()
        content.title = "Coming Up in 15 Min!"
        var body = "\"\(performance.title)\" – \(performance.timeString)"
        if let num = performance.number { body += " (#\(num))" }
        if !performance.performers.isEmpty {
            body += "\n" + performance.performerList
        }
        content.body = body
        content.sound = .default

        let comps = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute],
                                                    from: fireDate)
        let trigger = UNCalendarNotificationTrigger(dateMatching: comps, repeats: false)
        let request = UNNotificationRequest(identifier: performance.id,
                                            content: content,
                                            trigger: trigger)
        UNUserNotificationCenter.current().add(request) { error in
            if let error {
                print("Failed to schedule notification for \(performance.id): \(error)")
            }
        }
    }

    func cancelNotification(for performance: Performance) {
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(withIdentifiers: [performance.id])
    }

    func cancelAllNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
}
