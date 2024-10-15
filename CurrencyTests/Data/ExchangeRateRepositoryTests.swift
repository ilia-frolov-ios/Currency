//

import Foundation
import Testing
@testable import Currency

// MARK: - ExchangeRateRepositoryTests

@Suite("ExchangeRateRepository")
@MainActor
struct ExchangeRateRepositoryTests {

    let mockSession = MockURLSession()
    let sut: DefaultExchangeRateRepository

    init() {
        sut = DefaultExchangeRateRepository(session: mockSession)
    }

    // MARK: - Helpers

    func makeResponse(statusCode: Int) -> HTTPURLResponse {
        HTTPURLResponse(
            url: URL(string: "https://api.example.com")!,
            statusCode: statusCode,
            httpVersion: nil,
            headerFields: nil
        )!
    }

    func makeRatesJSON(base: String = "USD") -> Data {
        """
        {
            "base": "\(base)",
            "timestamp": 1234567890,
            "rates": {
                "EUR": 0.92,
                "CZK": 23.1
            }
        }
        """.data(using: .utf8)!
    }

    // MARK: - Tests

    @Test("fetches rates and returns ExchangeRate")
    func fetchRatesSuccess() async throws {
        mockSession.stubbedData = makeRatesJSON()
        mockSession.stubbedResponse = makeResponse(statusCode: 200)

        let result = try await sut.fetchRates(base: "USD")

        #expect(result.base == "USD")
        #expect(abs(result.rates["EUR"]! - 0.92) < 0.001)
        #expect(abs(result.rates["CZK"]! - 23.1) < 0.001)
    }

    @Test("throws on network error")
    func fetchRatesNetworkError() async {
        mockSession.stubbedError = URLError(.notConnectedToInternet)

        await #expect(throws: URLError.self) {
            try await sut.fetchRates(base: "USD")
        }
    }

    @Test("throws on non-200 response")
    func fetchRatesHTTPError() async {
        mockSession.stubbedData = Data()
        mockSession.stubbedResponse = makeResponse(statusCode: 500)

        await #expect(throws: ExchangeRateRepositoryError.self) {
            try await sut.fetchRates(base: "USD")
        }
    }
}
