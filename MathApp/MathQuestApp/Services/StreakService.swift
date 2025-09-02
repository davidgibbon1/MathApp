import Foundation

protocol StreakService {
    func currentStreak() -> Int
    func registerOpen() -> Int
}

final class DefaultStreakService: StreakService {
    private let userDefaults: UserDefaults
    private let keys = UserDefaultsKeys.self

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func currentStreak() -> Int {
        userDefaults.integer(forKey: keys.streak)
    }

    func registerOpen() -> Int {
        let today = Date.todayISO()
        let lastOpen = userDefaults.string(forKey: keys.lastOpenISO)

        var streak = userDefaults.integer(forKey: keys.streak)
        if let last = lastOpen, let lastDate = ISO8601DateFormatter().date(from: last) {
            if Calendar.current.isDateInYesterday(lastDate) {
                streak += 1
            } else if !Calendar.current.isDateInToday(lastDate) {
                streak = 1
            }
        } else {
            streak = max(streak, 1)
        }

        userDefaults.set(today, forKey: keys.lastOpenISO)
        userDefaults.set(streak, forKey: keys.streak)
        return streak
    }
}


