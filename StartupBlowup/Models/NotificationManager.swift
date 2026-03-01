import UserNotifications

class NotificationManager {
    static let shared = NotificationManager()

    private init() {}

    /// Request notification permission from user
    func requestPermission(completion: @escaping (Bool) -> Void) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, _ in
            DispatchQueue.main.async {
                completion(granted)
            }
        }
    }

    /// Schedule a daily notification at 9:00 AM with a random failure lesson
    func scheduleDailyNotification() {
        // Remove existing daily notifications
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["daily_failure"])

        let failures = FailureData.failures
        let randomFailure = failures.randomElement()!

        let content = UNMutableNotificationContent()
        content.title = "💥 Today's Startup Lesson"
        content.body = "\"\(randomFailure.reason)\" — Learn from \(randomFailure.companyName)'s failure!"
        content.sound = .default
        content.badge = 1

        // Trigger at 9:00 AM every day
        var dateComponents = DateComponents()
        dateComponents.hour = 9
        dateComponents.minute = 0

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "daily_failure", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Notification scheduling error: \(error)")
            }
        }
    }

    /// Cancel all scheduled notifications
    func cancelAll() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }

    /// Check if notifications are enabled
    func checkPermission(completion: @escaping (Bool) -> Void) {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                completion(settings.authorizationStatus == .authorized)
            }
        }
    }
}
