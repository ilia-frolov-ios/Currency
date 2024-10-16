//

import UIKit
@testable import Currency

// MARK: - MockImageCacheService

final class MockImageCacheService: ImageCacheService, @unchecked Sendable {
    var stubbedImage: UIImage?
    var stubbedError: Error?
    private(set) var requestedURLs: [URL] = []

    func image(for url: URL) async throws -> UIImage {
        requestedURLs.append(url)
        if let error = stubbedError { throw error }
        return stubbedImage!
    }
}
