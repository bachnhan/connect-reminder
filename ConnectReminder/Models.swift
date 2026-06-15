import Foundation

struct Contact: Identifiable, Codable {
    var id = UUID()
    var name: String
    var email: String?
    var phone: String?
    var intervalDays: Int
    var lastConnectedDate: Date
}
