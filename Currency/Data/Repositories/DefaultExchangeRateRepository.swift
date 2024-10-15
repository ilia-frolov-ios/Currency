//

import Foundation

// MARK: - DefaultExchangeRateRepository

struct DefaultExchangeRateRepository: ExchangeRateRepository {
    private let session: URLSessionProtocol
    private let baseURL = "https://api.exchangeratesapi.io/v1/latest"

    init(session: URLSessionProtocol = URLSession.shared) {
        self.session = session
    }

    func fetchRates(base: String) async throws -> ExchangeRate {
        guard let url = URL(string: "\(baseURL)?base=\(base)") else {
            throw ExchangeRateRepositoryError.invalidData
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw ExchangeRateRepositoryError.invalidResponse
        }

        let dto = try JSONDecoder().decode(ExchangeRateDTO.self, from: data)
        return dto.exchangeRate
    }
}
