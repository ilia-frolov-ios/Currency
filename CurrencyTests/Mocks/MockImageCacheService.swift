//

import Foundation
@testable import Currency

// MARK: - MockImageCacheService

final class MockImageCacheService: ImageCacheService, @unchecked Sendable {
    var stubbedData: Data?
    var stubbedError: Error?
    private(set) var requestedURLs: [URL] = []

    func imageData(for url: URL) async throws -> Data {
        requestedURLs.append(url)
        if let error = stubbedError { throw error }
        return stubbedData!
    }
}
