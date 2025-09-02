import Foundation

protocol ProgressService {
    func totalXP() -> Int
    func addXP(_ amount: Int)
    func markLevelCompleted(_ id: String)
    func isLevelCompleted(_ id: String) -> Bool
}

final class DefaultProgressService: ProgressService {
    private let userDefaults: UserDefaults
    private let keys = UserDefaultsKeys.self

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func totalXP() -> Int {
        userDefaults.integer(forKey: keys.totalXP)
    }

    func addXP(_ amount: Int) {
        let newXP = totalXP() + max(0, amount)
        userDefaults.set(newXP, forKey: keys.totalXP)
    }

    func markLevelCompleted(_ id: String) {
        var set = Set(userDefaults.stringArray(forKey: keys.completedLevels) ?? [])
        set.insert(id)
        userDefaults.set(Array(set), forKey: keys.completedLevels)
    }

    func isLevelCompleted(_ id: String) -> Bool {
        let set = Set(userDefaults.stringArray(forKey: keys.completedLevels) ?? [])
        return set.contains(id)
    }
}


