import Foundation

struct UserProfile: Codable, Hashable {
    var streak: Int
    var lastOpenISODate: String?
    var totalXP: Int
}


