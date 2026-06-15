import Testing
import Foundation
@testable import ConnectReminder

@Suite("Connect Reminder Logic Tests")
@MainActor
struct ConnectReminderTests {
    
    @Test("Add Contact and Status Decay Logic")
    func testAddContactAndStatusDecay() async {
        let state = AppState()
        state.resetApp()
        
        state.addContact(name: "Nguyen Van A", email: "a@example.com", phone: "0900000000", zalo: "0900000000", facebook: "van.a.facebook", intervalDays: 10)
        
        #expect(state.contacts.count == 1)
        let contact = state.contacts[0]
        #expect(contact.name == "Nguyen Van A")
        #expect(contact.intervalDays == 10)
        #expect(contact.status == .safe)
        #expect(contact.zalo == "0900000000")
        #expect(contact.facebook == "van.a.facebook")
        #expect(contact.connectionHistory.count == 1)
    }
    
    @Test("Urgency Status Calculations")
    func testStatusThresholds() {
        let now = Date()
        
        // 1. Safe status (elapsed <= 50% of interval)
        let safeContact = Contact(name: "Safe Guy", intervalDays: 10, lastConnectedDate: now)
        #expect(safeContact.status == .safe)
        
        // 2. Warning status (50% < elapsed <= 100% of interval)
        let sixDaysAgo = Calendar.current.date(byAdding: .day, value: -6, to: now)!
        let warningContact = Contact(name: "Warning Guy", intervalDays: 10, lastConnectedDate: sixDaysAgo)
        #expect(warningContact.status == .warning)
        
        // 3. Overdue status (elapsed > 100% of interval)
        let elevenDaysAgo = Calendar.current.date(byAdding: .day, value: -11, to: now)!
        let overdueContact = Contact(name: "Overdue Guy", intervalDays: 10, lastConnectedDate: elevenDaysAgo)
        #expect(overdueContact.status == .overdue)
        #expect(overdueContact.overdueDays >= 1.0)
    }
    
    @Test("Check-in Updates History and Resets Timer")
    func testCheckInResetsTimer() {
        let state = AppState()
        state.resetApp()
        
        state.addContact(name: "Friend", email: nil, phone: nil, zalo: nil, facebook: nil, intervalDays: 5)
        let contactId = state.contacts[0].id
        
        // Mock backdating lastConnectedDate to make it overdue
        let sixDaysAgo = Calendar.current.date(byAdding: .day, value: -6, to: Date())!
        state.contacts[0].lastConnectedDate = sixDaysAgo
        #expect(state.contacts[0].status == .overdue)
        
        // Check in
        state.markConnected(contactId: contactId)
        
        #expect(state.contacts[0].status == .safe)
        #expect(state.contacts[0].connectionHistory.count == 2)
    }
    
    @Test("Update Contact with Zalo and Facebook fields")
    func testUpdateContactSocials() {
        let state = AppState()
        state.resetApp()
        
        state.addContact(name: " Nguyen ", email: nil, phone: nil, zalo: nil, facebook: nil, intervalDays: 7)
        let contactId = state.contacts[0].id
        
        state.updateContact(contactId: contactId, name: " Nguyen Updated ", email: "new@email.com", phone: "123", zalo: "zalo123", facebook: "fb123", intervalDays: 14)
        
        let contact = state.contacts[0]
        #expect(contact.name == "Nguyen Updated")
        #expect(contact.email == "new@email.com")
        #expect(contact.phone == "123")
        #expect(contact.zalo == "zalo123")
        #expect(contact.facebook == "fb123")
        #expect(contact.intervalDays == 14)
    }
}
