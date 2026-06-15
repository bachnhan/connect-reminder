import Foundation

struct Contact: Identifiable, Codable {
    var id = UUID()
    var name: String
    var email: String?
    var phone: String?
    var zalo: String?
    var facebook: String?
    var intervalDays: Int
    var lastConnectedDate: Date
    var connectionHistory: [Date] = []
    
    enum ConnectionStatus: String, Codable {
        case safe
        case warning
        case overdue
    }
    
    var daysSinceLastConnection: Double {
        let seconds = Date().timeIntervalSince(lastConnectedDate)
        return max(0.0, seconds / 86400.0)
    }
    
    var overdueDays: Double {
        return max(0.0, daysSinceLastConnection - Double(intervalDays))
    }
    
    var status: ConnectionStatus {
        let elapsed = daysSinceLastConnection
        let interval = Double(intervalDays)
        if elapsed <= interval * 0.5 {
            return .safe
        } else if elapsed <= interval {
            return .warning
        } else {
            return .overdue
        }
    }
    
    enum CodingKeys: String, CodingKey {
        case id, name, email, phone, intervalDays, lastConnectedDate, connectionHistory, zalo, facebook
    }
    
    init(id: UUID = UUID(), name: String, email: String? = nil, phone: String? = nil, zalo: String? = nil, facebook: String? = nil, intervalDays: Int, lastConnectedDate: Date, connectionHistory: [Date] = []) {
        self.id = id
        self.name = name
        self.email = email
        self.phone = phone
        self.zalo = zalo
        self.facebook = facebook
        self.intervalDays = intervalDays
        self.lastConnectedDate = lastConnectedDate
        self.connectionHistory = connectionHistory
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        self.name = try container.decode(String.self, forKey: .name)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.phone = try container.decodeIfPresent(String.self, forKey: .phone)
        self.zalo = try container.decodeIfPresent(String.self, forKey: .zalo)
        self.facebook = try container.decodeIfPresent(String.self, forKey: .facebook)
        self.intervalDays = try container.decode(Int.self, forKey: .intervalDays)
        self.lastConnectedDate = try container.decode(Date.self, forKey: .lastConnectedDate)
        self.connectionHistory = try container.decodeIfPresent([Date].self, forKey: .connectionHistory) ?? []
    }
}

