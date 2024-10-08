//

// MARK: - DefaultFetchRatesUseCase

struct DefaultFetchRatesUseCase: FetchRatesUseCase {
    private let repository: ExchangeRateRepository

    init(repository: ExchangeRateRepository) {
        self.repository = repository
    }

    func execute(base: String) async throws -> ExchangeRate {
        try await repository.fetchRates(base: base)
    }
}
