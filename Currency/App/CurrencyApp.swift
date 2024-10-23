//
//  CurrencyApp.swift
//  Currency
//
//  Created by Frolov Ilya on 18.04.2026.
//

import SwiftUI

@main
struct CurrencyApp: App {
    @StateObject private var coordinator = AppCoordinator()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(coordinator)
        }
    }
}
