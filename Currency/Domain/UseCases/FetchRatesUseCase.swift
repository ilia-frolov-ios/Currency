//

// MARK: - FetchRatesUseCase

protocol FetchRatesUseCase {
    func execute(base: String) async throws -> ExchangeRate
}
