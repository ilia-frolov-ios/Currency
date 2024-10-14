//

import Foundation

// MARK: - DefaultCurrencyRepository

struct DefaultCurrencyRepository: CurrencyRepository {

    private let storage: StorageService
    private let storageKey = "saved_currency_codes"

    init(storage: StorageService) {
        self.storage = storage
    }

    func allCurrencies() throws -> [Currency] {
        guard let url = Bundle.main.url(forResource: "currencies", withExtension: "json") else {
            throw CurrencyRepositoryError.fileNotFound
        }

        let data = try Data(contentsOf: url)
        let dtos = try JSONDecoder().decode([CurrencyDTO].self, from: data)
        return dtos.map(\.currency)
    }

    func savedCurrencyCodes() -> [String] {
        storage.array(forKey: storageKey) ?? []
    }

    func save(codes: [String]) throws {
        storage.set(codes, forKey: storageKey)
    }
}
