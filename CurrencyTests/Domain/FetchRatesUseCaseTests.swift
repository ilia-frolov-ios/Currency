//

import Foundation
import Testing
@testable import Currency

// MARK: - FetchRatesUseCaseTests

@Suite("FetchRatesUseCase")
struct FetchRatesUseCaseTests {

    let mockRepo = MockExchangeRateRepository()
    lazy var sut = DefaultFetchRatesUseCase(repository: mockRepo)

    let stubRates = ExchangeRate(
        base: "USD",
        rates: ["EUR": 0.92, "CZK": 23.1],
        timestamp: Date()
    )

    @Test("fetches rates from repository with correct base")
    mutating func fetchPassesBaseToRepo() async throws {
        mockRepo.stubbedRates = stubRates

        let result = try await sut.execute(base: "USD")

        #expect(mockRepo.lastBase == "USD")
        #expect(result == stubRates)
    }

    @Test("propagates repository error")
    mutating func fetchPropagatesError() async {
        mockRepo.stubbedError = URLError(.notConnectedToInternet)

        await #expect(throws: URLError.self) {
            try await sut.execute(base: "USD")
        }
    }

    @Test("calls repository exactly once per execute")
    mutating func fetchCallsRepoOnce() async throws {
        mockRepo.stubbedRates = stubRates

        _ = try await sut.execute(base: "USD")

        #expect(mockRepo.fetchCallCount == 1)
    }
}
