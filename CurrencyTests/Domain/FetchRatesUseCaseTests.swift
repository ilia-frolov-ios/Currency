//

import Foundation
import Testing
@testable import Currency

// MARK: - FetchRatesUseCaseTests

@Suite("FetchRatesUseCase")
struct FetchRatesUseCaseTests {

    let mockRepo: MockExchangeRateRepository
    let sut: DefaultFetchRatesUseCase

    init() {
        mockRepo = MockExchangeRateRepository()
        sut = DefaultFetchRatesUseCase(repository: mockRepo)
    }

    @Test("fetches rates from repository with correct base")
    func fetchPassesBaseToRepo() async throws {
        let stubRates = ExchangeRate(
            base: "USD",
            rates: ["EUR": 0.92, "CZK": 23.1],
            timestamp: Date()
        )
        mockRepo.stubbedRates = stubRates

        let result = try await sut.execute(base: "USD")

        #expect(mockRepo.lastBase == "USD")
        #expect(result == stubRates)
    }

    @Test("propagates repository error")
    func fetchPropagatesError() async {
        mockRepo.stubbedError = URLError(.notConnectedToInternet)

        await #expect(throws: URLError.self) {
            try await sut.execute(base: "USD")
        }
    }

    @Test("calls repository exactly once per execute")
    func fetchCallsRepoOnce() async throws {
        let stubRates = ExchangeRate(
            base: "USD",
            rates: ["EUR": 0.92, "CZK": 23.1],
            timestamp: Date()
        )
        mockRepo.stubbedRates = stubRates

        _ = try await sut.execute(base: "USD")

        #expect(mockRepo.fetchCallCount == 1)
    }
}
