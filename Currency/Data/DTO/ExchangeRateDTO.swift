//

import Foundation

// MARK: - ExchangeRateDTO

struct ExchangeRateDTO: Decodable {
    let base: String
    let timestamp: TimeInterval
    let rates: [String: Double]

    var exchangeRate: ExchangeRate {
        ExchangeRate(
            base: base,
            rates: rates,
            timestamp: Date(timeIntervalSince1970: timestamp)
        )
    }
}
