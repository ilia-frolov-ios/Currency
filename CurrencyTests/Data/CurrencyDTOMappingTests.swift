//

import Foundation
import Testing
@testable import Currency

// MARK: - CurrencyDTOMappingTests

@Suite("CurrencyDTO Mapping")
@MainActor
struct CurrencyDTOMappingTests {

    @Test("maps all fields correctly")
    func mapsAllFields() throws {
        let json = """
        {
            "code": "USD",
            "name": "US Dollar",
            "symbol": "$",
            "flag": "https://flagcdn.com/w80/us.png"
        }
        """.data(using: .utf8)!

        let dto = try JSONDecoder().decode(CurrencyDTO.self, from: json)
        let currency = dto.currency

        #expect(currency.code == "USD")
        #expect(currency.name == "US Dollar")
        #expect(currency.symbol == "$")
        #expect(currency.flagURL == URL(string: "https://flagcdn.com/w80/us.png"))
    }

    @Test("maps nil flagURL when flag is missing")
    func mapsNilFlagURL() throws {
        let json = """
        {
            "code": "USD",
            "name": "US Dollar",
            "symbol": "$"
        }
        """.data(using: .utf8)!

        let dto = try JSONDecoder().decode(CurrencyDTO.self, from: json)

        #expect(dto.currency.flagURL == nil)
    }
}
