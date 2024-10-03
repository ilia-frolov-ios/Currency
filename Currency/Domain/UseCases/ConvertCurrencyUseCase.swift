//

// MARK: - ConvertCurrencyUseCase

protocol ConvertCurrencyUseCase {
    func convert(
        amount: Double,
        from base: String,
        using rates: ExchangeRate
    ) -> [String: Double]
}
