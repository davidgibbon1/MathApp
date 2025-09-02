import Foundation

struct DependencyContainer {
    let streakService: StreakService
    let questionService: QuestionService
    let progressService: ProgressService
    let keypadValidator: KeypadValidator

    static var `default`: DependencyContainer {
        DependencyContainer(
            streakService: DefaultStreakService(),
            questionService: DefaultQuestionService(),
            progressService: DefaultProgressService(),
            keypadValidator: DefaultKeypadValidator()
        )
    }
}


