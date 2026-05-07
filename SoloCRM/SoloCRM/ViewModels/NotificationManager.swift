import UserNotifications
import Foundation

@Observable
final class NotificationManager {
    var isAuthorized = false

    static let shared = NotificationManager()

    private init() {}

    func requestAuthorization() async {
        do {
            isAuthorized = try await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .badge, .sound])
        } catch {
            print("Notification authorization failed: \(error)")
        }
    }

    func scheduleFollowUpReminder(id: UUID, title: String, dueDate: Date) {
        guard isAuthorized else { return }

        let content = UNMutableNotificationContent()
        content.title = "Follow-up Reminder"
        content.body = title
        content.sound = .default

        let triggerDate = Calendar.current.date(byAdding: .minute, value: -30, to: dueDate) ?? dueDate
        let components = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: triggerDate)
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)

        let request = UNNotificationRequest(identifier: id.uuidString, content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request) { error in
            if let error {
                print("Schedule notification failed: \(error)")
            }
        }
    }

    func cancelReminder(id: UUID) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [id.uuidString])
    }

    func checkAuthorization() async {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        isAuthorized = settings.authorizationStatus == .authorized
    }
}
