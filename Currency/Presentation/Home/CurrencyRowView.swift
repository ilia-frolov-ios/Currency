//

import SwiftUI

// MARK: - CurrencyRowView

struct CurrencyRowView: View {
    
    // MARK: - Properties
    
    let selected: SelectedCurrency
    let imageCache: ImageCacheService
    let isBase: Bool

    @State private var flagImage: Image? = nil

    var body: some View {
        HStack(spacing: 14) {
            flagView
            Text(selected.currency.name)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(isBase ? .black : Color("TextPrimary"))
            Spacer()
            Text(formattedValue)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(isBase ? .black : Color("TextPrimary"))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(isBase ? Color("AccentYellow") : Color("CardBackground"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
    // MARK: - Private properties

    private var flagView: some View {
        FlagImageView(
            url: selected.currency.flagURL,
            imageCache: imageCache,
            size: 36
        )
    }

    private var formattedValue: String {
        guard selected.convertedValue > 0 else {
            return "N/A"
        }
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2
        let value = formatter.string(from: NSNumber(value: selected.convertedValue)) ?? "0.00"
        return "\(value) \(selected.currency.symbol)"
    }
}
