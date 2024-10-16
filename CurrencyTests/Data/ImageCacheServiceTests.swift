//

import Testing
import UIKit
@testable import Currency

// MARK: - ImageCacheServiceTests

@Suite("ImageCacheService")
@MainActor
struct ImageCacheServiceTests {

    let sut = DefaultImageCacheService()
    let testURL = URL(string: "https://flagcdn.com/w80/us.png")!

    @Test("returns image for valid URL")
    func returnsImageForValidURL() async throws {
        let image = try await sut.image(for: testURL)

        #expect(image.size.width > 0)
    }

    @Test("returns same image on second request (cache hit)")
    func returnsCachedImageOnSecondRequest() async throws {
        let first  = try await sut.image(for: testURL)
        let second = try await sut.image(for: testURL)

        #expect(first.size == second.size)
    }

    @Test("throws on invalid URL response")
    func throwsOnInvalidURL() async {
        let invalidURL = URL(string: "https://invalid.url.xyz/flag.png")!

        await #expect(throws: (any Error).self) {
            try await sut.image(for: invalidURL)
        }
    }
}
