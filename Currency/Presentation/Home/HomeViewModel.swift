//

import Foundation
import Combine

// MARK: - HomeViewModel

@MainActor
final class HomeViewModel: ObservableObject {
    @Published private(set) var selectedCurrencies: [SelectedCurrency] = []
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var error: String? = nil

    private let fetchRatesUseCase: FetchRatesUseCase
    private let manageCurrenciesUseCase: ManageCurrenciesUseCase
    private let convertCurrencyUseCase: ConvertCurrencyUseCase

    init(
        fetchRatesUseCase: FetchRatesUseCase,
        manageCurrenciesUseCase: ManageCurrenciesUseCase,
        convertCurrencyUseCase: ConvertCurrencyUseCase
    ) {
        self.fetchRatesUseCase = fetchRatesUseCase
        self.manageCurrenciesUseCase = manageCurrenciesUseCase
        self.convertCurrencyUseCase = convertCurrencyUseCase
    }

    func loadCurrencies() async {}
    func select(_ currency: SelectedCurrency) async {}
    func remove(at offsets: IndexSet) {}
    func move(from source: IndexSet, to destination: Int) {}
}
