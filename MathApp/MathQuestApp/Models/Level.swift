import Foundation

struct Level: Identifiable, Codable, Hashable {
    let id: String
    let title: String
    let questionIDs: [String]
}

extension Level {
    static let sampleA1 = Level(id: "arithmetic_a1", title: "Arithmetic A1", questionIDs: ["a1_q1","a1_q2","a1_q3","a1_q4","a1_q5"])
}


