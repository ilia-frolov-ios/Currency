//

import Foundation

// MARK: - ExchangeRateDTO

struct ExchangeRateDTO: Decodable {
    let base: String
    let date: String?
    let rates: [String: Double]

    var exchangeRate: ExchangeRate {
        ExchangeRate(
            base: base,
            rates: rates,
            timestamp: Date()
        )
    }
}
