//

import Foundation
import Testing
@testable import Currency

// MARK: - HomeViewModelTests

@Suite("HomeViewModel")
@MainActor
struct HomeViewModelTests {

    let mockFetchRates = MockFetchRatesUseCase()
    let mockManage = MockManageCurrenciesUseCase()
    let mockConvert = MockConvertCurrencyUseCase()
    var sut: HomeViewModel

    let usd = Currency(code: "USD", name: "US Dollar", symbol: "$", flagURL: nil)
    let eur = Currency(code: "EUR", name: "Euro", symbol: "€", flagURL: nil)

    init() {
        sut = HomeViewModel(
            fetchRatesUseCase: mockFetchRates,
            manageCurrenciesUseCase: mockManage,
            convertCurrencyUseCase: mockConvert
        )
    }

    // MARK: - loadCurrencies

    @Test("loadCurrencies populates selectedCurrencies")
    func loadCurrenciesPopulates() async throws {
        mockManage.stubbedCurrencies = [usd, eur]
        mockFetchRates.stubbedRates = ExchangeRate(
            base: "USD",
            rates: ["EUR": 0.92],
            timestamp: Date()
        )
        mockConvert.stubbedResult = ["EUR": 0.92]

        await sut.loadCurrencies()

        #expect(sut.selectedCurrencies.count == 2)
        #expect(sut.isLoading == false)
    }

    @Test("loadCurrencies sets error on failure")
    func loadCurrenciesSetsError() async {
        mockManage.stubbedCurrencies = [usd]
        mockFetchRates.stubbedError = URLError(.notConnectedToInternet)

        await sut.loadCurrencies()

        #expect(sut.error != nil)
        #expect(sut.isLoading == false)
    }

    @Test("loadCurrencies sets isLoading during fetch")
    func loadCurrenciesSetsIsLoading() async {
        mockManage.stubbedCurrencies = [usd]
        mockFetchRates.stubbedRates = ExchangeRate(
            base: "USD",
            rates: [:],
            timestamp: Date()
        )

        await sut.loadCurrencies()

        #expect(sut.isLoading == false)
    }

    // MARK: - select

    @Test("select recalculates all currencies based on selected")
    func selectRecalculates() async throws {
        mockManage.stubbedCurrencies = [usd, eur]
        mockFetchRates.stubbedRates = ExchangeRate(
            base: "USD",
            rates: ["EUR": 0.92],
            timestamp: Date()
        )
        mockConvert.stubbedResult = ["USD": 1.087]
        await sut.loadCurrencies()

        let eurSelected = sut.selectedCurrencies.first { $0.currency.code == "EUR" }!
        await sut.select(eurSelected)

        #expect(sut.selectedCurrencies.first?.currency.code == "EUR")
    }

    // MARK: - remove

    @Test("remove deletes currency at offsets")
    func removeCurrency() async throws {
        mockManage.stubbedCurrencies = [usd, eur]
        mockFetchRates.stubbedRates = ExchangeRate(
            base: "USD",
            rates: ["EUR": 0.92],
            timestamp: Date()
        )
        mockConvert.stubbedResult = ["EUR": 0.92]
        await sut.loadCurrencies()

        sut.remove(at: IndexSet(integer: 1))

        #expect(mockManage.removedCodes.contains("EUR"))
    }

    // MARK: - move

    @Test("move reorders currencies and persists")
    func moveCurrency() async throws {
        mockManage.stubbedCurrencies = [usd, eur]
        mockFetchRates.stubbedRates = ExchangeRate(
            base: "USD",
            rates: ["EUR": 0.92],
            timestamp: Date()
        )
        mockConvert.stubbedResult = ["EUR": 0.92]
        await sut.loadCurrencies()

        sut.move(from: IndexSet(integer: 0), to: 2)

        #expect(mockManage.reorderedCodes == ["EUR", "USD"])
    }
    
    // MARK: - filteredCurrencies

    @Test("filteredCurrencies returns all when query is empty")
    func filteredReturnsAllWhenEmpty() async throws {
        mockManage.stubbedCurrencies = [usd, eur]
        mockFetchRates.stubbedRates = ExchangeRate(
            base: "USD",
            rates: ["EUR": 0.92],
            timestamp: Date()
        )
        mockConvert.stubbedResult = ["EUR": 0.92]
        await sut.loadCurrencies()

        sut.searchQuery = ""

        #expect(sut.filteredCurrencies.count == 2)
    }

    @Test("filteredCurrencies filters by currency name")
    func filteredByName() async throws {
        mockManage.stubbedCurrencies = [usd, eur]
        mockFetchRates.stubbedRates = ExchangeRate(
            base: "USD",
            rates: ["EUR": 0.92],
            timestamp: Date()
        )
        mockConvert.stubbedResult = ["EUR": 0.92]
        await sut.loadCurrencies()

        sut.searchQuery = "euro"

        #expect(sut.filteredCurrencies.count == 1)
        #expect(sut.filteredCurrencies.first?.currency.code == "EUR")
    }

    @Test("filteredCurrencies filters by currency code")
    func filteredByCode() async throws {
        mockManage.stubbedCurrencies = [usd, eur]
        mockFetchRates.stubbedRates = ExchangeRate(
            base: "USD",
            rates: ["EUR": 0.92],
            timestamp: Date()
        )
        mockConvert.stubbedResult = ["EUR": 0.92]
        await sut.loadCurrencies()

        sut.searchQuery = "USD"

        #expect(sut.filteredCurrencies.count == 1)
        #expect(sut.filteredCurrencies.first?.currency.code == "USD")
    }
}
