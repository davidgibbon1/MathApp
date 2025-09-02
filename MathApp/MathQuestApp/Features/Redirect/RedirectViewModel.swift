import Foundation

final class RedirectViewModel: ObservableObject {
    @Published var question: Question?
    @Published var input: String = ""
    @Published var isCorrect: Bool? = nil

    private let questionService: QuestionService
    private let keypadValidator: KeypadValidator

    init(questionService: QuestionService, keypadValidator: KeypadValidator) {
        self.questionService = questionService
        self.keypadValidator = keypadValidator
        load()
    }

    func load() {
        let q = questionService.loadLevel("arithmetic_a1").first
        question = q
        input = ""
        isCorrect = nil
    }

    func submit() {
        guard let q = question else { return }
        isCorrect = keypadValidator.isCorrect(input: input, answer: q.answer)
    }
}


