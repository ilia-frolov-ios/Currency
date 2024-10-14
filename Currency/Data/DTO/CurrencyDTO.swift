//

import Foundation

// MARK: - CurrencyDTO

struct CurrencyDTO: Decodable {
    let code: String
    let name: String
    let symbol: String
    let flagURL: String?

    var currency: Currency {
        Currency(
            code: code,
            name: name,
            symbol: symbol,
            flagURL: flagURL.flatMap(URL.init)
        )
    }
}
