# Currency

A currency conversion iOS app built with Swift, SwiftUI, and Clean Architecture.

## Features

- View a list of added currencies with live exchange rates
- Tap any currency to set it as the base — all others recalculate instantly
- Add currencies from a searchable collection organized alphabetically
- Reorder and remove currencies with drag & drop and swipe-to-delete
- Flag images loaded from the network and cached across the app

## Architecture

The project follows Clean Architecture with three layers:

**Domain** — pure Swift, no dependencies. Contains entities (`Currency`, `ExchangeRate`), repository protocols, and use cases (`ConvertCurrencyUseCase`, `FetchRatesUseCase`, `ManageCurrenciesUseCase`).

**Data** — implements domain protocols. Includes `DefaultCurrencyRepository` (local JSON), `DefaultExchangeRateRepository` (Frankfurter API), `DefaultImageCacheService` (NSCache + network), and `StorageService` (UserDefaults).

**Presentation** — MVVM with SwiftUI. `HomeViewModel` and `CurrencySelectorViewModel` depend only on domain protocols. `AppCoordinator` handles navigation. `DIContainer` wires everything together.

## Tech Stack

- Swift 6, SwiftUI
- Clean Architecture (Domain → Data → Presentation)
- MVVM-C (Coordinator pattern)
- TDD with Swift Testing framework
- Combine (`@Published`, `ObservableObject`)
- async/await for networking and image loading
- [Frankfurter API](https://www.frankfurter.app) for exchange rates
- [flagcdn.com](https://flagcdn.com) for flag images

## Testing

Unit tests cover all layers using Swift Testing (`@Suite`, `@Test`, `#expect`):

- Domain: `ConvertCurrencyUseCase`, `FetchRatesUseCase`, `ManageCurrenciesUseCase`
- Data: `CurrencyRepository`, `ExchangeRateRepository`, `ImageCacheService`
- Presentation: `HomeViewModel`, `CurrencySelectorViewModel`

All dependencies are injected via protocols — repositories and use cases are fully mockable.

## Requirements

- iOS 17+
- Xcode 16+
