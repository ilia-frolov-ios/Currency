//

import SwiftUI

//MARK: - CurrencySelectorView

struct CurrencySelectorView: View {
    @StateObject private var viewModel = DIContainer.shared.makeCurrencySelectorViewModel()
    @EnvironmentObject private var coordinator: AppCoordinator

    var body: some View {
        List(viewModel.filteredCurrencies) { currency in
            CurrencySelectorRowView(
                currency: currency,
                isSelected: viewModel.selectedCodes.contains(currency.code),
                imageCache: DIContainer.shared.imageCache
            )
            .contentShape(Rectangle())
            .onTapGesture {
                try? viewModel.toggle(currency)
            }
        }
        .listStyle(.plain)
        .searchable(text: $viewModel.searchQuery, prompt: "Search currencies")
        .navigationTitle("Add Currency")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            try? viewModel.load()
        }
    }
}
