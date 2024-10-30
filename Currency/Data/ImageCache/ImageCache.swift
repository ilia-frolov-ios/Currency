//

import Foundation

// MARK: - ImageCacheService

protocol ImageCacheService {
    func imageData(for url: URL) async throws -> Data
}
