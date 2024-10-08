//

import Testing
@testable import Currency

// MARK: - ManageCurrenciesUseCaseTests

@Suite("ManageCurrenciesUseCase")
struct ManageCurrenciesUseCaseTests {

    let mockRepo = MockCurrencyRepository()
    lazy var sut = DefaultManageCurrenciesUseCase(repository: mockRepo)

    let usd = Currency(code: "USD", name: "US Dollar",   symbol: "$",  flagURL: nil)
    let eur = Currency(code: "EUR", name: "Euro",         symbol: "€",  flagURL: nil)
    let czk = Currency(code: "CZK", name: "Czech Koruna", symbol: "Kč", flagURL: nil)

    @Test("loadSelected returns currencies matching saved codes in order")
    mutating func loadSelectedReturnsInOrder() throws {
        mockRepo.stubbedCurrencies = [usd, eur, czk]
        mockRepo.stubbedCodes = ["CZK", "USD"]

        let result = try sut.loadSelected()

        #expect(result.map(\.code) == ["CZK", "USD"])
    }

    @Test("loadSelected ignores unknown saved codes")
    mutating func loadSelectedIgnoresUnknown() throws {
        mockRepo.stubbedCurrencies = [usd, eur]
        mockRepo.stubbedCodes = ["USD", "JPY"]

        let result = try sut.loadSelected()

        #expect(result.map(\.code) == ["USD"])
    }

    @Test("add appends code and persists")
    mutating func addAppendsCurrency() throws {
        mockRepo.stubbedCurrencies = [usd, eur]
        mockRepo.stubbedCodes = ["USD"]

        try sut.add(eur)

        #expect(mockRepo.savedCodes == ["USD", "EUR"])
    }

    @Test("add ignores duplicate")
    mutating func addIgnoresDuplicate() throws {
        mockRepo.stubbedCurrencies = [usd, eur]
        mockRepo.stubbedCodes = ["USD"]

        try sut.add(usd)

        #expect(mockRepo.savedCodes == ["USD"])
    }

    @Test("remove deletes code and persists")
    mutating func removeCurrency() throws {
        mockRepo.stubbedCurrencies = [usd, eur]
        mockRepo.stubbedCodes = ["USD", "EUR"]

        try sut.remove(code: "EUR")

        #expect(mockRepo.savedCodes == ["USD"])
    }

    @Test("reorder persists new order")
    mutating func reorderCurrencies() throws {
        mockRepo.stubbedCodes = ["USD", "EUR", "CZK"]

        try sut.reorder(codes: ["CZK", "USD", "EUR"])

        #expect(mockRepo.savedCodes == ["CZK", "USD", "EUR"])
    }
}
