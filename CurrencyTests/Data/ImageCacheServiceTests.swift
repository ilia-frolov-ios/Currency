//

import Testing
import Foundation
@testable import Currency

// MARK: - ImageCacheServiceTests

@Suite("ImageCacheService")
struct ImageCacheServiceTests {

    let sut = DefaultImageCacheService()
    let testURL = URL(string: "https://flagcdn.com/w80/us.png")!

    @Test("returns data for valid URL")
    func returnsDataForValidURL() async throws {
        let data = try await sut.imageData(for: testURL)

        #expect(!data.isEmpty)
    }

    @Test("returns same data on second request (cache hit)")
    func returnsCachedDataOnSecondRequest() async throws {
        let first  = try await sut.imageData(for: testURL)
        let second = try await sut.imageData(for: testURL)

        #expect(first == second)
    }

    @Test("throws on invalid URL response")
    func throwsOnInvalidURL() async {
        let invalidURL = URL(string: "https://invalid.url.xyz/flag.png")!

        await #expect(throws: (any Error).self) {
            try await sut.imageData(for: invalidURL)
        }
    }
}
