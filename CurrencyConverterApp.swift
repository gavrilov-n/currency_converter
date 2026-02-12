//
//  CurrencyConverterApp.swift
//  CurrencyConverter
//
//  Created by Nikita on 11/02/2026.
//

import SwiftUI

@main
struct CurrencyConverterApp: App {
    var body: some Scene {
        WindowGroup {
            CurrencyConverterView(viewModel:CurrencyController())
        }
    }
}
