//

import Testing
@testable import Currency

// MARK: - CurrencySelectorViewModelTests

@Suite("CurrencySelectorViewModel")
@MainActor
struct CurrencySelectorViewModelTests {

    let mockManage = MockManageCurrenciesUseCase()
    let mockRepo = MockCurrencyRepository()
    var sut: CurrencySelectorViewModel

    let usd = Currency(code: "USD", name: "US Dollar", symbol: "$", flagURL: nil)
    let eur = Currency(code: "EUR", name: "Euro", symbol: "€", flagURL: nil)
    let czk = Currency(code: "CZK", name: "Czech Koruna", symbol: "Kč", flagURL: nil)

    init() {
        sut = CurrencySelectorViewModel(
            manageCurrenciesUseCase: mockManage,
            currencyRepository: mockRepo
        )
    }

    // MARK: - load

    @Test("load populates currencies from repository")
    func loadPopulatesCurrencies() throws {
        mockRepo.stubbedCurrencies = [usd, eur, czk]
        mockManage.stubbedCurrencies = [usd]

        try sut.load()

        #expect(sut.currencies.count == 3)
    }

    @Test("load populates selectedCodes from saved currencies")
    func loadPopulatesSelectedCodes() throws {
        mockRepo.stubbedCurrencies = [usd, eur, czk]
        mockManage.stubbedCurrencies = [usd, eur]

        try sut.load()

        #expect(sut.selectedCodes == ["USD", "EUR"])
    }

    // MARK: - filteredCurrencies

    @Test("filteredCurrencies returns all when query is empty")
    func filteredCurrenciesReturnsAllWhenEmpty() throws {
        mockRepo.stubbedCurrencies = [usd, eur, czk]
        mockManage.stubbedCurrencies = []
        try sut.load()

        sut.searchQuery = ""

        #expect(sut.filteredCurrencies.count == 3)
    }

    @Test("filteredCurrencies filters by name")
    func filteredCurrenciesFiltersByName() throws {
        mockRepo.stubbedCurrencies = [usd, eur, czk]
        mockManage.stubbedCurrencies = []
        try sut.load()

        sut.searchQuery = "euro"

        #expect(sut.filteredCurrencies.count == 1)
        #expect(sut.filteredCurrencies.first?.code == "EUR")
    }

    @Test("filteredCurrencies filters by code")
    func filteredCurrenciesFiltersByCode() throws {
        mockRepo.stubbedCurrencies = [usd, eur, czk]
        mockManage.stubbedCurrencies = []
        try sut.load()

        sut.searchQuery = "CZK"

        #expect(sut.filteredCurrencies.count == 1)
        #expect(sut.filteredCurrencies.first?.code == "CZK")
    }

    // MARK: - toggle

    @Test("toggle adds currency when not selected")
    func toggleAddsCurrency() throws {
        mockRepo.stubbedCurrencies = [usd, eur]
        mockManage.stubbedCurrencies = [usd]
        try sut.load()

        try sut.toggle(eur)

        #expect(sut.selectedCodes.contains("EUR"))
        #expect(mockManage.addedCurrencies.contains(eur))
    }

    @Test("toggle removes currency when already selected")
    func toggleRemovesCurrency() throws {
        mockRepo.stubbedCurrencies = [usd, eur]
        mockManage.stubbedCurrencies = [usd, eur]
        try sut.load()

        try sut.toggle(eur)

        #expect(!sut.selectedCodes.contains("EUR"))
        #expect(mockManage.removedCodes.contains("EUR"))
    }
}
