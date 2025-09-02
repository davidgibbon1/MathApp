import SwiftUI

enum AppRoute: Hashable {
    case home
    case map
    case level(Level)
    case redirect
}

final class AppRouter: ObservableObject {
    @Published var path: [AppRoute] = []

    func goHome() { path = [.home] }
    func push(_ route: AppRoute) { path.append(route) }
    func pop() { _ = path.popLast() }
    func reset() { path.removeAll() }
}


