import Foundation
import Observation
import SwiftUI

@Observable
@MainActor
class AppState {
    var userSelected: Bool = false
    var userName: String = ""
    var contacts: [Contact] = []
    var isMuted: Bool = false
    
    init() {
        loadState()
        NotificationManager.shared.requestAuthorization()
    }
    
    func selectUser(name: String) {
        self.userSelected = true
        self.userName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        if self.userName.count > 20 {
            self.userName = String(self.userName.prefix(20))
        }
        if self.userName.isEmpty {
            self.userName = "User"
        }
        saveState()
    }
    
    func addContact(name: String, email: String?, phone: String?, zalo: String?, facebook: String?, intervalDays: Int) {
        var cleanName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        if cleanName.count > 20 {
            cleanName = String(cleanName.prefix(20))
        }
        if cleanName.isEmpty {
            cleanName = "Unnamed"
        }
        
        let cleanZalo = zalo?.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanFacebook = facebook?.trimmingCharacters(in: .whitespacesAndNewlines)
        
        let safeInterval = intervalDays > 0 ? intervalDays : 7
        let now = Date()
        
        let newContact = Contact(
            name: cleanName,
            email: email,
            phone: phone,
            zalo: cleanZalo?.isEmpty == true ? nil : cleanZalo,
            facebook: cleanFacebook?.isEmpty == true ? nil : cleanFacebook,
            intervalDays: safeInterval,
            lastConnectedDate: now,
            connectionHistory: [now]
        )
        self.contacts.append(newContact)
        NotificationManager.shared.scheduleReminder(for: newContact)
        saveState()
    }
    
    func markConnected(contactId: UUID) {
        guard let index = contacts.firstIndex(where: { $0.id == contactId }) else { return }
        let now = Date()
        contacts[index].lastConnectedDate = now
        contacts[index].connectionHistory.append(now)
        NotificationManager.shared.scheduleReminder(for: contacts[index])
        saveState()
        
        if !isMuted {
            SoundEffect.success.play()
        }
    }
    
    func deleteContact(contactId: UUID) {
        guard let index = contacts.firstIndex(where: { $0.id == contactId }) else { return }
        let contact = contacts[index]
        NotificationManager.shared.cancelReminder(for: contact)
        contacts.remove(at: index)
        saveState()
    }
    
    func updateContact(contactId: UUID, name: String, email: String?, phone: String?, zalo: String?, facebook: String?, intervalDays: Int) {
        guard let index = contacts.firstIndex(where: { $0.id == contactId }) else { return }
        var cleanName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        if cleanName.count > 20 {
            cleanName = String(cleanName.prefix(20))
        }
        if cleanName.isEmpty {
            cleanName = "Unnamed"
        }
        
        let cleanZalo = zalo?.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanFacebook = facebook?.trimmingCharacters(in: .whitespacesAndNewlines)
        let safeInterval = intervalDays > 0 ? intervalDays : 7
        
        contacts[index].name = cleanName
        contacts[index].email = email
        contacts[index].phone = phone
        contacts[index].zalo = cleanZalo?.isEmpty == true ? nil : cleanZalo
        contacts[index].facebook = cleanFacebook?.isEmpty == true ? nil : cleanFacebook
        contacts[index].intervalDays = safeInterval
        
        NotificationManager.shared.scheduleReminder(for: contacts[index])
        saveState()
    }
    
    func resetApp() {
        self.userSelected = false
        self.userName = ""
        self.contacts = []
        self.isMuted = false
        
        NotificationManager.shared.cancelAllReminders()
        UserDefaults.standard.removeObject(forKey: "ConnectReminderState")
        saveState()
    }
    
    // MARK: - Persistence
    
    private struct PersistedState: Codable {
        let userSelected: Bool
        let userName: String
        let contacts: [Contact]
        let isMuted: Bool?
    }
    
    func saveState() {
        let stateToPersist = PersistedState(
            userSelected: userSelected,
            userName: userName,
            contacts: contacts,
            isMuted: isMuted
        )
        
        if let encoded = try? JSONEncoder().encode(stateToPersist) {
            UserDefaults.standard.set(encoded, forKey: "ConnectReminderState")
        }
    }
    
    private func loadState() {
        if let savedData = UserDefaults.standard.data(forKey: "ConnectReminderState"),
           let decoded = try? JSONDecoder().decode(PersistedState.self, from: savedData) {
            self.userSelected = decoded.userSelected
            self.userName = decoded.userName
            self.contacts = decoded.contacts
            self.isMuted = decoded.isMuted ?? false
        }
    }
}

