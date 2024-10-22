//

import Foundation
import Combine

// MARK: - CurrencySelectorViewModel

@MainActor
final class CurrencySelectorViewModel: ObservableObject {
    @Published private(set) var currencies: [Currency] = []
    @Published private(set) var selectedCodes: Set<String> = []
    @Published var searchQuery: String = ""

    private let manageCurrenciesUseCase: ManageCurrenciesUseCase
    private let currencyRepository: CurrencyRepository

    init(
        manageCurrenciesUseCase: ManageCurrenciesUseCase,
        currencyRepository: CurrencyRepository
    ) {
        self.manageCurrenciesUseCase = manageCurrenciesUseCase
        self.currencyRepository = currencyRepository
    }

    var filteredCurrencies: [Currency] {
        guard !searchQuery.isEmpty else { return currencies }
        return currencies.filter {
            $0.name.localizedCaseInsensitiveContains(searchQuery) ||
            $0.code.localizedCaseInsensitiveContains(searchQuery)
        }
    }

    func load() throws {}
    func toggle(_ currency: Currency) throws {}
}
