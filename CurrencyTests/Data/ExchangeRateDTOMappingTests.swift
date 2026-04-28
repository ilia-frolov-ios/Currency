//

import Foundation
import Testing
@testable import Currency

@Suite("ExchangeRateDTO Mapping")
@MainActor
struct ExchangeRateDTOMappingTests {

    @Test("maps all fields correctly")
    func mapsAllFields() throws {
        let json = """
        {
            "base": "USD",
            "date": "2024-10-01",
            "rates": {
                "EUR": 0.92,
                "CZK": 23.1
            }
        }
        """.data(using: .utf8)!

        let dto = try JSONDecoder().decode(ExchangeRateDTO.self, from: json)
        let rate = dto.exchangeRate

        #expect(rate.base == "USD")
        #expect(abs(rate.rates["EUR"]! - 0.92) < 0.001)
        #expect(abs(rate.rates["CZK"]! - 23.1) < 0.001)
    }

    @Test("maps correctly when date is missing")
    func mapsWithoutDate() throws {
        let json = """
        {
            "base": "EUR",
            "rates": {
                "USD": 1.087
            }
        }
        """.data(using: .utf8)!

        let dto = try JSONDecoder().decode(ExchangeRateDTO.self, from: json)

        #expect(dto.exchangeRate.base == "EUR")
        #expect(dto.date == nil)
    }
}
