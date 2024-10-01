//

import Foundation

// MARK: - SelectedCurrency

struct SelectedCurrency: Identifiable, Equatable {
    let currency: Currency
    var convertedValue: Double

    var id: String { currency.id }
}
