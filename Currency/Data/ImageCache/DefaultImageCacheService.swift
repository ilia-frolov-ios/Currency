//

import Foundation

// MARK: - DefaultImageCacheService

final class DefaultImageCacheService: ImageCacheService {
    private let cache = NSCache<NSURL, NSData>()
    private let session: URLSessionProtocol

    init(session: URLSessionProtocol = URLSession.shared) {
        self.session = session
    }

    func imageData(for url: URL) async throws -> Data {
        if let cached = cache.object(forKey: url as NSURL) {
            return cached as Data
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw ImageCacheServiceError.invalidResponse
        }

        cache.setObject(data as NSData, forKey: url as NSURL)
        return data
    }
}
