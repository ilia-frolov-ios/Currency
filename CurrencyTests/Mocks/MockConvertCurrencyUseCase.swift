//

@testable import Currency

//MARK: - MockConvertCurrencyUseCase

final class MockConvertCurrencyUseCase: ConvertCurrencyUseCase, @unchecked Sendable {
    var stubbedResult: [String: Double] = [:]

    func convert(
        amount: Double,
        from base: String,
        using rates: ExchangeRate
    ) -> [String: Double] {
        stubbedResult
    }
}
