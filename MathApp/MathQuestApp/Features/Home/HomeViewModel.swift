import Foundation

final class HomeViewModel: ObservableObject {
    @Published var streak: Int = 0
    @Published var totalXP: Int = 0

    private let streakService: StreakService
    private let progressService: ProgressService

    init(streakService: StreakService, progressService: ProgressService) {
        self.streakService = streakService
        self.progressService = progressService
        refresh()
    }

    func refresh() {
        streak = streakService.registerOpen()
        totalXP = progressService.totalXP()
    }
}


