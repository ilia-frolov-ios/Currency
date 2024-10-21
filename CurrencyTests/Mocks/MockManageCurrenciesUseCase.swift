//

@testable import Currency

// MARK: - MockManageCurrenciesUseCase

final class MockManageCurrenciesUseCase: ManageCurrenciesUseCase, @unchecked Sendable {
    var stubbedCurrencies: [Currency] = []
    var stubbedError: Error?
    private(set) var addedCurrencies: [Currency] = []
    private(set) var removedCodes: [String] = []
    private(set) var reorderedCodes: [String] = []

    func loadSelected() throws -> [Currency] {
        if let error = stubbedError { throw error }
        return stubbedCurrencies
    }

    func add(_ currency: Currency) throws {
        if let error = stubbedError { throw error }
        addedCurrencies.append(currency)
    }

    func remove(code: String) throws {
        if let error = stubbedError { throw error }
        removedCodes.append(code)
    }

    func reorder(codes: [String]) throws {
        if let error = stubbedError { throw error }
        reorderedCodes = codes
    }
}
