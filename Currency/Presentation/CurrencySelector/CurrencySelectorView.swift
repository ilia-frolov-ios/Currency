//

import SwiftUI

//MARK: - CurrencySelectorView

struct CurrencySelectorView: View {
    @StateObject private var viewModel = DIContainer.shared.makeCurrencySelectorViewModel()
    @EnvironmentObject private var coordinator: AppCoordinator
    @State private var scrollProxy: ScrollViewProxy? = nil

    var groupedCurrencies: [(String, [Currency])] {
        let filtered = viewModel.filteredCurrencies
        let grouped = Dictionary(grouping: filtered) {
            String($0.name.prefix(1)).uppercased()
        }
        return grouped.sorted { $0.key < $1.key }
    }

    var body: some View {
        ZStack {
            Color("AppBackground").ignoresSafeArea()

            VStack(spacing: 0) {
                header
                searchBar
                currencyGrid
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            try? viewModel.load()
        }
    }

    // MARK: - Header

    private var header: some View {
        ZStack {
            Text("Add")
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(Color("TextPrimary"))

            HStack {
                Button("Done") {
                    coordinator.pop()
                }
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(Color("AccentYellow"))

                Spacer()
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 52)
        .padding(.bottom, 14)
        .overlay(alignment: .top) {
            Text("Type a currency name")
                .font(.caption)
                .foregroundStyle(Color("TextSecondary"))
                .padding(.top, 16)
        }
    }

    // MARK: - Search

    private var searchBar: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Color("TextSecondary"))
            TextField("Search all", text: $viewModel.searchQuery)
                .foregroundStyle(Color("TextPrimary"))
                .tint(Color("AccentYellow"))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color("CardBackground"))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }

    // MARK: - Grid

    private var currencyGrid: some View {
        HStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView(.vertical, showsIndicators: false) {
                    LazyVStack(alignment: .leading, spacing: 0) {
                        ForEach(groupedCurrencies, id: \.0) { letter, currencies in
                            sectionView(letter: letter, currencies: currencies)
                                .id(letter)
                        }
                    }
                    .padding(.bottom, 20)
                }
                .onAppear { scrollProxy = proxy }
            }

            alphabetIndex
        }
    }

    // MARK: - Section

    private func sectionView(letter: String, currencies: [Currency]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(letter)
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(Color("AccentYellow"))
                .padding(.leading, 20)
                .padding(.top, 16)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(currencies) { currency in
                        CurrencySelectorCardView(
                            currency: currency,
                            isSelected: viewModel.selectedCodes.contains(currency.code),
                            imageCache: DIContainer.shared.imageCache
                        )
                        .onTapGesture {
                            try? viewModel.toggle(currency)
                        }
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }

    // MARK: - Alphabet Index

    private var alphabetIndex: some View {
        VStack(spacing: 2) {
            ForEach(groupedCurrencies.map(\.0), id: \.self) { letter in
                Button {
                    withAnimation {
                        scrollProxy?.scrollTo(letter, anchor: .top)
                    }
                } label: {
                    Text(letter)
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(Color("AccentYellow"))
                        .frame(width: 16)
                }
            }
        }
        .padding(.trailing, 4)
    }
}
