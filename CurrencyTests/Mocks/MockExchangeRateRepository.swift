//

@testable import Currency

// MARK: - MockExchangeRateRepository

final class MockExchangeRateRepository: ExchangeRateRepository {
    var stubbedRates: ExchangeRate?
    var stubbedError: Error?
    private(set) var fetchCallCount = 0
    private(set) var lastBase: String?

    func fetchRates(base: String) async throws -> ExchangeRate {
        fetchCallCount += 1
        lastBase = base
        if let error = stubbedError { throw error }
        return stubbedRates!
    }
}
