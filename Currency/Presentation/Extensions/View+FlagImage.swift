//

import SwiftUI

// MARK: - View+FlagImage

extension View {
    func loadFlag(from url: URL?, imageCache: ImageCacheService) async -> Image? {
        guard let url else { return nil }
        guard let data = try? await imageCache.imageData(for: url) else { return nil }
        guard let uiImage = UIImage(data: data) else { return nil }
        
        return Image(uiImage: uiImage)
    }
}
