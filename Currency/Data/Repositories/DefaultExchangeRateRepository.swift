//

// MARK: - DefaultExchangeRateRepository

struct DefaultExchangeRateRepository: ExchangeRateRepository {
    func fetchRates(base: String) async throws -> ExchangeRate {
        fatalError("Not implemented")
    }
}
