import Foundation

struct MapNode: Identifiable, Codable, Hashable {
    let id: String
    let title: String
    var locked: Bool
    var completed: Bool
}


