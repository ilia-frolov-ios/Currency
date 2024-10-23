//

import Foundation

// ЬФКЛЖ - DIContainer

final class DIContainer {
    static let shared = DIContainer()

    // MARK: - Storage

    private lazy var storageService: StorageService = UserDefaults.standard

    // MARK: - Repositories

    private lazy var currencyRepository: CurrencyRepository = DefaultCurrencyRepository(
        storage: storageService
    )

    private lazy var exchangeRateRepository: ExchangeRateRepository = DefaultExchangeRateRepository(
        session: URLSession.shared
    )

    // MARK: - ImageCache

    lazy var imageCache: ImageCacheService = DefaultImageCacheService()

    // MARK: - UseCases

    private lazy var fetchRatesUseCase: FetchRatesUseCase = DefaultFetchRatesUseCase(
        repository: exchangeRateRepository
    )

    private lazy var manageCurrenciesUseCase: ManageCurrenciesUseCase = DefaultManageCurrenciesUseCase(
        repository: currencyRepository
    )

    private lazy var convertCurrencyUseCase: ConvertCurrencyUseCase = DefaultConvertCurrencyUseCase()

    // MARK: - ViewModels

    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(
            fetchRatesUseCase: fetchRatesUseCase,
            manageCurrenciesUseCase: manageCurrenciesUseCase,
            convertCurrencyUseCase: convertCurrencyUseCase
        )
    }

    func makeCurrencySelectorViewModel() -> CurrencySelectorViewModel {
        CurrencySelectorViewModel(
            manageCurrenciesUseCase: manageCurrenciesUseCase,
            currencyRepository: currencyRepository
        )
    }
}
