import Foundation

struct Question: Identifiable, Codable, Hashable {
    let id: String
    let prompt: String
    let answer: Double
    let choices: [Double]?
}


