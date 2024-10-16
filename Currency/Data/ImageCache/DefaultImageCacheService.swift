//

import UIKit

// MARK: - DefaultImageCacheService

final class DefaultImageCacheService: ImageCacheService {
    private let cache = NSCache<NSURL, UIImage>()
    private let session: URLSessionProtocol

    init(session: URLSessionProtocol = URLSession.shared) {
        self.session = session
    }

    func image(for url: URL) async throws -> UIImage {
        if let cached = cache.object(forKey: url as NSURL) {
            return cached
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw ImageCacheServiceError.invalidResponse
        }

        guard let image = UIImage(data: data) else {
            throw ImageCacheServiceError.invalidData
        }

        cache.setObject(image, forKey: url as NSURL)
        return image
    }
}
