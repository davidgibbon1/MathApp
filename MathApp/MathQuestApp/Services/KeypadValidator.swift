import Foundation

protocol KeypadValidator {
    func isCorrect(input: String, answer: Double) -> Bool
}

final class DefaultKeypadValidator: KeypadValidator {
    func isCorrect(input: String, answer: Double) -> Bool {
        guard let value = Double(input.replacingOccurrences(of: ",", with: ".")) else { return false }
        return abs(value - answer) < 0.000_1
    }
}


