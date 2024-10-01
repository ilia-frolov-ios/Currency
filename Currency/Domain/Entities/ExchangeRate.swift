//

import Foundation

// MARK: - ExchangeRate

struct ExchangeRate: Equatable {
    let base: String
    let rates: [String: Double]
    let timestamp: Date
}
