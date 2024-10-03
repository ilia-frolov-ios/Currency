//

// MARK: - CurrencyRepository

protocol CurrencyRepository {
    func allCurrencies() throws -> [Currency]
    func savedCurrencyCodes() -> [String]
    func save(codes: [String]) throws
}
