//

// MARK: - DefaultManageCurrenciesUseCase

struct DefaultManageCurrenciesUseCase: ManageCurrenciesUseCase {
    private let repository: CurrencyRepository

    init(repository: CurrencyRepository) {
        self.repository = repository
    }

    func loadSelected() throws -> [Currency] {
        let all = try repository.allCurrencies()
        let codes = repository.savedCurrencyCodes()
        let map = Dictionary(uniqueKeysWithValues: all.map { ($0.code, $0) })
        return codes.compactMap { map[$0] }
    }

    func add(_ currency: Currency) throws {
        var codes = repository.savedCurrencyCodes()
        guard !codes.contains(currency.code) else { return }
        codes.append(currency.code)
        try repository.save(codes: codes)
    }

    func remove(code: String) throws {
        var codes = repository.savedCurrencyCodes()
        codes.removeAll { $0 == code }
        try repository.save(codes: codes)
    }

    func reorder(codes: [String]) throws {
        try repository.save(codes: codes)
    }
}
