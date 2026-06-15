import Foundation
import Observation
import SwiftUI

@Observable
class AppState {
    var userSelected: Bool = false
    var userName: String = ""
    var contacts: [Contact] = []
    
    init() {
        loadState()
    }
    
    func selectUser(name: String) {
        self.userSelected = true
        // Enforce 20 characters limit
        self.userName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        if self.userName.count > 20 {
            self.userName = String(self.userName.prefix(20))
        }
        if self.userName.isEmpty {
            self.userName = "User"
        }
        saveState()
    }
    
    func addContact(name: String, email: String?, phone: String?, intervalDays: Int) {
        var cleanName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        if cleanName.count > 20 {
            cleanName = String(cleanName.prefix(20))
        }
        if cleanName.isEmpty {
            cleanName = "Unnamed"
        }
        
        let safeInterval = intervalDays > 0 ? intervalDays : 7
        
        let newContact = Contact(
            name: cleanName,
            email: email,
            phone: phone,
            intervalDays: safeInterval,
            lastConnectedDate: Date()
        )
        self.contacts.append(newContact)
        saveState()
    }
    
    func resetApp() {
        self.userSelected = false
        self.userName = ""
        self.contacts = []
        
        UserDefaults.standard.removeObject(forKey: "ConnectReminderState")
        saveState()
    }
    
    // MARK: - Persistence
    
    private struct PersistedState: Codable {
        let userSelected: Bool
        let userName: String
        let contacts: [Contact]
    }
    
    func saveState() {
        let stateToPersist = PersistedState(
            userSelected: userSelected,
            userName: userName,
            contacts: contacts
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
        }
    }
}
