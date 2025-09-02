import Foundation

protocol QuestionService {
    func loadLevel(_ levelId: String) -> [Question]
}

final class DefaultQuestionService: QuestionService {
    func loadLevel(_ levelId: String) -> [Question] {
        // Attempt to load bundled template JSON first, else fallback to simple RNG
        if let questions = loadFromBundle(levelId: levelId) { return questions }
        return Self.randomQuestions()
    }

    private func loadFromBundle(levelId: String) -> [Question]? {
        guard let url = Bundle.main.url(forResource: levelId, withExtension: "json", subdirectory: "Resources/Templates") else {
            return nil
        }
        do {
            let data = try Data(contentsOf: url)
            struct Template: Codable { let questions: [Question] }
            let decoded = try JSONDecoder().decode(Template.self, from: data)
            return decoded.questions
        } catch {
            return nil
        }
    }

    private static func randomQuestions() -> [Question] {
        var results: [Question] = []
        for i in 1...5 {
            let a = Int.random(in: 1...10)
            let b = Int.random(in: 1...10)
            let ans = a + b
            results.append(Question(id: "rng_\(i)", prompt: "\(a) + \(b) = ?", answer: Double(ans), choices: [Double(ans-1), Double(ans), Double(ans+1), Double(ans+2)]))
        }
        return results
    }
}


