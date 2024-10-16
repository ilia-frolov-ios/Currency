//

import UIKit

// MARK: - DefaultImageCacheService

final class DefaultImageCacheService: ImageCacheService {
    func image(for url: URL) async throws -> UIImage {
        fatalError("Not implemented")
    }
}
