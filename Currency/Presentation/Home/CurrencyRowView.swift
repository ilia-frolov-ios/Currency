//

import SwiftUI

// MARK: - CurrencyRowView

struct CurrencyRowView: View {
    let selected: SelectedCurrency
    let imageCache: ImageCacheService

    @State private var flag: UIImage? = nil

    var body: some View {
        HStack(spacing: 12) {
            flagView
            VStack(alignment: .leading, spacing: 2) {
                Text(selected.currency.code)
                    .font(.headline)
                Text(selected.currency.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Text(formattedValue)
                .font(.headline)
                .monospacedDigit()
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

    private var formattedValue: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2
        return "\(selected.currency.symbol)\(formatter.string(from: NSNumber(value: selected.convertedValue)) ?? "0.00")"
    }

    private func loadFlag() async {
        guard let url = selected.currency.flagURL else { return }
        flag = try? await imageCache.image(for: url)
    }
}
