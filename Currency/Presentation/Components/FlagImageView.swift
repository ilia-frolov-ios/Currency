//

import SwiftUI

// MARK: - FlagImageView

struct FlagImageView: View {
    let url: URL?
    let imageCache: ImageCacheService
    let size: CGFloat

    @State private var flagImage: Image? = nil

    var body: some View {
        Group {
            if let flagImage {
                flagImage
                    .resizable()
                    .scaledToFill()
            } else {
                Color.gray.opacity(0.3)
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .task {
            await loadFlag()
        }
    }
    
    private func loadFlag() async {
        flagImage = await loadFlag(from: url, imageCache: imageCache)
    }
}
