//

import Testing
@testable import Currency

@Suite("CurrencyRepository")
struct CurrencyRepositoryTests {

    let mockStorage = MockStorageService()
    lazy var sut = DefaultCurrencyRepository(storage: mockStorage)

    // MARK: - allCurrencies

    @Test("loads currencies from bundle JSON")
    mutating func loadsCurrenciesFromJSON() throws {
        let currencies = try sut.allCurrencies()

        #expect(!currencies.isEmpty)
        #expect(currencies.contains { $0.code == "USD" })
        #expect(currencies.contains { $0.code == "EUR" })
    }

    // MARK: - savedCurrencyCodes

    @Test("returns empty array when nothing saved")
    mutating func returnsEmptyWhenNothingSaved() {
        let codes = sut.savedCurrencyCodes()

        #expect(codes.isEmpty)
    }

    @Test("returns saved codes from storage")
    mutating func returnsSavedCodes() {
        mockStorage.set(["USD", "EUR"], forKey: "saved_currency_codes")

        let codes = sut.savedCurrencyCodes()

        #expect(codes == ["USD", "EUR"])
    }

    // MARK: - save

    @Test("persists codes to storage")
    mutating func persistsCodesToStorage() throws {
        try sut.save(codes: ["USD", "EUR", "CZK"])

        let saved = mockStorage.array(forKey: "saved_currency_codes")
        #expect(saved == ["USD", "EUR", "CZK"])
    }
}
