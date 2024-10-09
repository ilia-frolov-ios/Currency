//

import Foundation

// MARK: - ExchangeRate

struct ExchangeRate: Sendable {
    let base: String
    let rates: [String: Double]
    let timestamp: Date
}

extension ExchangeRate: Equatable {
    nonisolated static func == (lhs: ExchangeRate, rhs: ExchangeRate) -> Bool {
        lhs.base == rhs.base &&
        lhs.rates == rhs.rates &&
        lhs.timestamp == rhs.timestamp
    }
}
