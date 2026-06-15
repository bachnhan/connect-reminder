import Foundation
import UserNotifications

class NotificationManager {
    static let shared = NotificationManager()
    
    private init() {}
    
    func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("Notification authorization error: \(error)")
            }
        }
    }
    
    func scheduleReminder(for contact: Contact) {
        cancelReminder(for: contact)
        
        let content = UNMutableNotificationContent()
        content.title = "Time to connect! 🔔"
        content.body = "You haven't connected with \(contact.name) in \(contact.intervalDays) days."
        content.sound = .default
        
        let calendar = Calendar.current
        guard let triggerDate = calendar.date(byAdding: .day, value: contact.intervalDays, to: contact.lastConnectedDate) else {
            return
        }
        
        let timeInterval = triggerDate.timeIntervalSince(Date())
        guard timeInterval > 0 else {
            // Do not schedule a notification for a date already in the past
            return
        }
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: timeInterval, repeats: false)
        let request = UNNotificationRequest(identifier: contact.id.uuidString, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Failed to schedule notification: \(error)")
            }
        }
    }
    
    func cancelReminder(for contact: Contact) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [contact.id.uuidString])
    }
    
    func cancelAllReminders() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
}
