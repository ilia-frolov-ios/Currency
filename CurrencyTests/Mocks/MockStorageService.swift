//

@testable import Currency

// MARK: - MockStorageService

final class MockStorageService: StorageService, @unchecked Sendable {
    private var storage: [String: [String]] = [:]

    func array(forKey key: String) -> [String]? {
        storage[key]
    }

    func set(_ value: [String], forKey key: String) {
        storage[key] = value
    }
}
