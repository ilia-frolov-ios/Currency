//

import Foundation
@testable import Currency

// MARK: - MockURLSession

final class MockURLSession: URLSessionProtocol, @unchecked Sendable {
    var stubbedData: Data?
    var stubbedResponse: URLResponse?
    var stubbedError: Error?
    private(set) var lastURL: URL?

    func data(from url: URL) async throws -> (Data, URLResponse) {
        lastURL = url
        if let error = stubbedError { throw error }
        return (stubbedData!, stubbedResponse!)
    }
}
