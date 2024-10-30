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
        .task {
            await loadFlag()
        }
    }
    
    // MARK: - Private properties

    private var flagView: some View {
        Group {
            if let flagImage {
                flagImage
                    .resizable()
                    .scaledToFill()
            } else {
                Color.gray.opacity(0.3)
            }
        }
        .frame(width: 36, height: 36)
        .clipShape(Circle())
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

    private func loadFlag() async {
        guard let url = selected.currency.flagURL else { return }
        guard let data = try? await imageCache.imageData(for: url) else { return }
        guard let uiImage = UIImage(data: data) else { return }
        flagImage = Image(uiImage: uiImage)
    }
}
