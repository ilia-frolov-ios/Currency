//

import SwiftUI

// MARK: - HomeView

struct HomeView: View {
    @StateObject private var viewModel = DIContainer.shared.makeHomeViewModel()
    @EnvironmentObject private var coordinator: AppCoordinator
    @State private var searchQuery = ""

    var filteredCurrencies: [SelectedCurrency] {
        guard !searchQuery.isEmpty else { return viewModel.selectedCurrencies }
        return viewModel.selectedCurrencies.filter {
            $0.currency.name.localizedCaseInsensitiveContains(searchQuery) ||
            $0.currency.code.localizedCaseInsensitiveContains(searchQuery)
        }
    }

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            ZStack {
                Color("AppBackground").ignoresSafeArea()

                VStack(alignment: .leading, spacing: 0) {
                    header
                    searchBar
                    content
                }
            }
            .navigationBarHidden(true)
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .currencySelector:
                    CurrencySelectorView()
                }
            }
            .task {
                await viewModel.loadCurrencies()
            }
        }
    }

    // MARK: - Header

    private var header: some View {
        HStack(alignment: .center) {
            Button {
                coordinator.navigate(to: .currencySelector)
            } label: {
                Image("icAdd")
                    .resizable()
                    .frame(width: 36, height: 36)
            }
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 8)
        .overlay(
            Text("Currency")
                .font(.system(size: 34, weight: .bold))
                .foregroundStyle(Color("TextPrimary"))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .offset(y: 40)
        )
        .padding(.bottom, 40)
    }

    // MARK: - Search

    private var searchBar: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Color("TextSecondary"))
            TextField("Search", text: $searchQuery)
                .foregroundStyle(Color("TextPrimary"))
                .tint(Color("AccentYellow"))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color("CardBackground"))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .padding(.horizontal, 20)
        .padding(.bottom, 16)
    }

    // MARK: - Content

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading {
            Spacer()
            ProgressView()
                .tint(Color("AccentYellow"))
            Spacer()
        } else if let error = viewModel.error {
            Spacer()
            errorView(message: error)
            Spacer()
        } else if viewModel.selectedCurrencies.isEmpty {
            Spacer()
            emptyView
            Spacer()
        } else {
            currencyList
        }
    }

    private var currencyList: some View {
        ScrollView {
            LazyVStack(spacing: 10) {
                ForEach(filteredCurrencies) { selected in
                    CurrencyRowView(
                        selected: selected,
                        imageCache: DIContainer.shared.imageCache,
                        isBase: selected.currency.code == filteredCurrencies.first?.currency.code
                    )
                    .onTapGesture {
                        Task { await viewModel.select(selected) }
                    }
                    .contextMenu {
                        Button(role: .destructive) {
                            if let index = viewModel.selectedCurrencies.firstIndex(where: {
                                $0.id == selected.id
                            }) {
                                viewModel.remove(at: IndexSet(integer: index))
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
    }

    private var emptyView: some View {
        VStack(spacing: 12) {
            Image(systemName: "dollarsign.circle")
                .font(.system(size: 48))
                .foregroundStyle(Color("AccentYellow"))
            Text("No Currencies")
                .font(.headline)
                .foregroundStyle(Color("TextPrimary"))
            Text("Tap + to add currencies")
                .font(.subheadline)
                .foregroundStyle(Color("TextSecondary"))
        }
    }

    private func errorView(message: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 48))
                .foregroundStyle(Color("AccentYellow"))
            Text("Something went wrong")
                .font(.headline)
                .foregroundStyle(Color("TextPrimary"))
            Text(message)
                .font(.subheadline)
                .foregroundStyle(Color("TextSecondary"))
                .multilineTextAlignment(.center)
        }
        .padding(.horizontal, 40)
    }
}
