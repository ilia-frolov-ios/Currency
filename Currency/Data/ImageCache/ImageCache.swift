//

import UIKit

// MARK: - ImageCache

protocol ImageCacheService {
    func image(for url: URL) async throws -> UIImage
}
