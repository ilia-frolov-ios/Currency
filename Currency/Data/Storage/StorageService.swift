//

import Foundation

// MARK: - StorageService

protocol StorageService {
    func array(forKey key: String) -> [String]?
    func set(_ value: [String], forKey key: String)
}

extension UserDefaults: StorageService {
    func array(forKey key: String) -> [String]? {
        object(forKey: key) as? [String]
    }

    func set(_ value: [String], forKey key: String) {
        set(value as Any, forKey: key)
    }
}
