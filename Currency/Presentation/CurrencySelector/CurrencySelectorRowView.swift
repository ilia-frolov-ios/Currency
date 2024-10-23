//

import SwiftUI

// MARK: - CurrencySelectorRowView

struct CurrencySelectorRowView: View {
    let currency: Currency
    let isSelected: Bool
    let imageCache: ImageCacheService

    @State private var flag: UIImage? = nil

    var body: some View {
        HStack(spacing: 12) {
            flagView
            VStack(alignment: .leading, spacing: 2) {
                Text(currency.code)
                    .font(.headline)
                Text(currency.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            if isSelected {
                Image(systemName: "checkmark")
                    .foregroundStyle(.blue)
            }
        }
        .padding(.vertical, 4)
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
                Color.secondary.opacity(0.2)
            }
        }
        .frame(width: 40, height: 27)
        .clipShape(RoundedRectangle(cornerRadius: 4))
    }

    private func loadFlag() async {
        guard let url = currency.flagURL else { return }
        flag = try? await imageCache.image(for: url)
    }
}
