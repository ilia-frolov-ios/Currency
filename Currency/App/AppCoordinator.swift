//

import Combine
import SwiftUI

enum AppRoute {
    case currencySelector
}

// MARK: - AppCoordinator

final class AppCoordinator: ObservableObject {
    @Published var path = NavigationPath()

    func navigate(to route: AppRoute) {
        path.append(route)
    }

    func pop() {
        path.removeLast()
    }
}
