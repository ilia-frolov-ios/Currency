//

import SwiftUI

// MARK: - CurrencySelectorCardView

struct CurrencySelectorCardView: View {
    let currency: Currency
    let isSelected: Bool
    let imageCache: ImageCacheService

    @State private var flag: UIImage? = nil

    var body: some View {
        VStack(spacing: 8) {
            flagView
                .padding(.top, 16)

            Text(currency.name.uppercased())
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(isSelected ? .black : Color("TextPrimary"))
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)

            Text(currency.code)
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(isSelected ? .black : Color("TextPrimary"))
                .padding(.bottom, 16)
        }
        .frame(width: 110, height: 150)
        .background(isSelected ? Color("AccentYellow") : Color("CardBackground"))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .task {
            await loadFlag()
        }
    }

    private var flagView: some View {
        Group {
            if let flag {
                Image(uiImage: flag)
                    .resizable()
                    .scaledToFill()
            } else {
                Color.gray.opacity(0.3)
            }
        }
        .frame(width: 56, height: 56)
        .clipShape(Circle())
    }

    private func loadFlag() async {
        guard let url = currency.flagURL else { return }
        flag = try? await imageCache.image(for: url)
    }
}
