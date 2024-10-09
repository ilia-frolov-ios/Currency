//

import Foundation

// MARK: - Currency

struct Currency: Identifiable, Equatable, Hashable, Sendable {
    let code: String
    let name: String
    let symbol: String
    let flagURL: URL?

    var id: String { code }
}
