//

// MARK: - DefaultCurrencyRepository

struct DefaultCurrencyRepository: CurrencyRepository {
    init(storage: StorageService) {}

    func allCurrencies() throws -> [Currency] { [] }
    func savedCurrencyCodes() -> [String] { [] }
    func save(codes: [String]) throws {}
}
