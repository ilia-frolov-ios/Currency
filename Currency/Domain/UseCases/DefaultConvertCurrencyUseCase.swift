//

// MARK: - DefaultConvertCurrencyUseCase

struct DefaultConvertCurrencyUseCase: ConvertCurrencyUseCase {

    func convert(
        amount: Double,
        from base: String,
        using rates: ExchangeRate
    ) -> [String: Double] {
        guard !rates.rates.isEmpty else { return [:] }

        if base == rates.base {
            return rates.rates.mapValues { $0 * amount }
        }

        guard let baseRate = rates.rates[base] else { return [:] }

        let inApiBase = amount / baseRate
        var result = rates.rates.mapValues { $0 * inApiBase }
        result[rates.base] = inApiBase
        result.removeValue(forKey: base)

        return result
    }
}
