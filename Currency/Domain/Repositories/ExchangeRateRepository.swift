//

// MARK: - ExchangeRateRepository

protocol ExchangeRateRepository {
    func fetchRates(base: String) async throws -> ExchangeRate
}
