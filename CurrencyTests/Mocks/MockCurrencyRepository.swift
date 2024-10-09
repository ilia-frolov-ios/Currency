//

@testable import Currency

// MARK: - MockCurrencyRepository

final class MockCurrencyRepository: CurrencyRepository, @unchecked Sendable {
    var stubbedCurrencies: [Currency] = []
    var stubbedCodes: [String] = []
    var stubbedError: Error?
    private(set) var savedCodes: [String] = []

    func allCurrencies() throws -> [Currency] {
        if let error = stubbedError { throw error }
        return stubbedCurrencies
    }

    func savedCurrencyCodes() -> [String] { stubbedCodes }

    func save(codes: [String]) throws {
        if let error = stubbedError { throw error }
        savedCodes = codes
    }
}
