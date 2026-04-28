//

import Foundation
import Combine
import SwiftUI

// MARK: - HomeViewModel

@MainActor
final class HomeViewModel: ObservableObject {
    @Published private(set) var selectedCurrencies: [SelectedCurrency] = []
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var error: String? = nil
    @Published var searchQuery: String = ""

    var filteredCurrencies: [SelectedCurrency] {
        guard !searchQuery.isEmpty else { return selectedCurrencies }
        return selectedCurrencies.filter {
            $0.currency.name.localizedCaseInsensitiveContains(searchQuery) ||
            $0.currency.code.localizedCaseInsensitiveContains(searchQuery)
        }
    }

    private let fetchRatesUseCase: FetchRatesUseCase
    private let manageCurrenciesUseCase: ManageCurrenciesUseCase
    private let convertCurrencyUseCase: ConvertCurrencyUseCase

    private var currentRates: ExchangeRate?
    private var baseCurrency: Currency?

    init(
        fetchRatesUseCase: FetchRatesUseCase,
        manageCurrenciesUseCase: ManageCurrenciesUseCase,
        convertCurrencyUseCase: ConvertCurrencyUseCase
    ) {
        self.fetchRatesUseCase = fetchRatesUseCase
        self.manageCurrenciesUseCase = manageCurrenciesUseCase
        self.convertCurrencyUseCase = convertCurrencyUseCase
    }

    // MARK: - Public

    func loadCurrencies() async {
        isLoading = true
        error = nil

        do {
            let currencies = try manageCurrenciesUseCase.loadSelected()
            guard !currencies.isEmpty else {
                selectedCurrencies = []
                isLoading = false
                return
            }

            let base = baseCurrency ?? currencies[0]
            let rates = try await fetchRatesUseCase.execute(base: base.code)
            currentRates = rates
            baseCurrency = base

            selectedCurrencies = buildSelectedCurrencies(
                currencies: currencies,
                base: base,
                rates: rates
            )
        } catch {
            self.error = error.localizedDescription
        }

        isLoading = false
    }

    func select(_ currency: SelectedCurrency) async {
        guard let rates = currentRates else { return }
        let currencies = selectedCurrencies.map(\.currency)
        let base = currency.currency
        baseCurrency = base

        do {
            let newRates = try await fetchRatesUseCase.execute(base: base.code)
            currentRates = newRates
            selectedCurrencies = buildSelectedCurrencies(
                currencies: currencies,
                base: base,
                rates: newRates
            )
        } catch {
            // fallback — пересчитываем по старым rates
            selectedCurrencies = buildSelectedCurrencies(
                currencies: currencies,
                base: base,
                rates: rates
            )
        }
    }

    func remove(at offsets: IndexSet) {
        offsets.forEach { index in
            let code = selectedCurrencies[index].currency.code
            try? manageCurrenciesUseCase.remove(code: code)
        }
        selectedCurrencies.remove(atOffsets: offsets)
    }

    func move(from source: IndexSet, to destination: Int) {
        selectedCurrencies.move(fromOffsets: source, toOffset: destination)
        let codes = selectedCurrencies.map(\.currency.code)
        try? manageCurrenciesUseCase.reorder(codes: codes)
    }

    // MARK: - Private

    private func buildSelectedCurrencies(
        currencies: [Currency],
        base: Currency,
        rates: ExchangeRate
    ) -> [SelectedCurrency] {
        let converted = convertCurrencyUseCase.convert(
            amount: 1.0,
            from: base.code,
            using: rates
        )

        let sorted = ([base] + currencies.filter { $0.code != base.code })

        return sorted.map { currency in
            let value = currency.code == base.code ? 1.0 : (converted[currency.code] ?? 0.0)
            return SelectedCurrency(currency: currency, convertedValue: value)
        }
    }
}
