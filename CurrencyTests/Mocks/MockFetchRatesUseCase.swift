//

@testable import Currency

// MARK: - MockFetchRatesUseCase

final class MockFetchRatesUseCase: FetchRatesUseCase, @unchecked Sendable {
    var stubbedRates: ExchangeRate?
    var stubbedError: Error?
    private(set) var executeCallCount = 0
    private(set) var lastBase: String?

    func execute(base: String) async throws -> ExchangeRate {
        executeCallCount += 1
        lastBase = base
        if let error = stubbedError { throw error }
        return stubbedRates!
    }
}
