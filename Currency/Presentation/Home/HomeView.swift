//

import SwiftUI

// MARK: - HomeView

struct HomeView: View {
    @StateObject private var viewModel = DIContainer.shared.makeHomeViewModel()
    @EnvironmentObject private var coordinator: AppCoordinator

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            content
                .navigationTitle("Currencies")
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .currencySelector:
                        CurrencySelectorView()
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            coordinator.navigate(to: .currencySelector)
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }
                .task {
                    await viewModel.loadCurrencies()
                }
        }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading {
            ProgressView()
        } else if let error = viewModel.error {
            errorView(message: error)
        } else if viewModel.selectedCurrencies.isEmpty {
            emptyView
        } else {
            currencyList
        }
    }

    private var currencyList: some View {
        List {
            ForEach(viewModel.selectedCurrencies) { selected in
                CurrencyRowView(
                    selected: selected,
                    imageCache: DIContainer.shared.imageCache
                )
                .contentShape(Rectangle())
                .onTapGesture {
                    Task { await viewModel.select(selected) }
                }
            }
            .onDelete { offsets in
                viewModel.remove(at: offsets)
            }
            .onMove { source, destination in
                viewModel.move(from: source, to: destination)
            }
        }
        .listStyle(.plain)
    }

    private var emptyView: some View {
        ContentUnavailableView(
            "No Currencies",
            systemImage: "dollarsign.circle",
            description: Text("Tap + to add currencies")
        )
    }

    private func errorView(message: String) -> some View {
        ContentUnavailableView(
            "Something went wrong",
            systemImage: "exclamationmark.triangle",
            description: Text(message)
        )
    }
}
