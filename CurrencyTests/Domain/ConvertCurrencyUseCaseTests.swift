//

import Foundation
import Testing
@testable import Currency

// MARK: - ConvertCurrencyUseCaseTests

@Suite("ConvertCurrencyUseCase")
struct ConvertCurrencyUseCaseTests {

    let sut = DefaultConvertCurrencyUseCase()

    let usdRates = ExchangeRate(
        base: "USD",
        rates: ["EUR": 0.92, "CZK": 23.1, "GBP": 0.79],
        timestamp: Date()
    )

    @Test("converts from base currency to all others")
    func convertFromBase() {
        let result = sut.convert(amount: 1.0, from: "USD", using: usdRates)

        #expect(abs(result["EUR"]! - 0.92)  < 0.001)
        #expect(abs(result["CZK"]! - 23.1)  < 0.001)
        #expect(abs(result["GBP"]! - 0.79)  < 0.001)
    }

    @Test("scales correctly for non-unit base amounts",
          arguments: [2.0, 5.0, 100.0])
    func convertFromBaseScaled(amount: Double) {
        let result = sut.convert(amount: amount, from: "USD", using: usdRates)

        #expect(abs(result["EUR"]! - 0.92 * amount) < 0.001)
        #expect(abs(result["CZK"]! - 23.1 * amount) < 0.001)
    }

    @Test("converts cross-currency through API base")
    func convertCrossCurrency() {
        let result = sut.convert(amount: 1.0, from: "EUR", using: usdRates)

        #expect(abs(result["USD"]! - (1.0 / 0.92))   < 0.001)
        #expect(abs(result["CZK"]! - (23.1 / 0.92))  < 0.001)
        #expect(result["EUR"] == nil)
    }

    @Test("returns empty when rates dictionary is empty")
    func convertEmptyRates() {
        let emptyRates = ExchangeRate(base: "USD", rates: [:], timestamp: Date())

        let result = sut.convert(amount: 1.0, from: "USD", using: emptyRates)

        #expect(result.isEmpty)
    }

    @Test("returns empty when base not found in rates")
    func convertUnknownBase() {
        let result = sut.convert(amount: 1.0, from: "JPY", using: usdRates)

        #expect(result.isEmpty)
    }
}
