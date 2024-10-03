//

// MARK: - ManageCurrenciesUseCase

protocol ManageCurrenciesUseCase {
    func loadSelected() throws -> [Currency]
    func add(_ currency: Currency) throws
    func remove(code: String) throws
    func reorder(codes: [String]) throws
}
