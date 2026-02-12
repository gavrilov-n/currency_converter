//
//  CurrencyConverterView.swift
//  CurrencyConverter
//
//  Created by Nikita on 11/02/2026.
//

import SwiftUI

struct CurrencyConverterView: View {
    
    @StateObject var viewModel: CurrencyController
    @FocusState private var isFocused: Bool
    var body: some View {
        NavigationStack{
            VStack(alignment:.center){
                TextField("EUR amount: ", value: $viewModel.currency.amount, format: .number)
                    .focused($isFocused)
                    .padding(.leading)
                    .frame(height: 50)
                    .frame(maxWidth: .infinity)
                    .background(Color.gray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .padding(70)
                    .keyboardType(.decimalPad)
                
                Text("USD: \(viewModel.usdValue.formatted(.currency(code: "USD")))")
                Text("Yuan: \(viewModel.yuanValue.formatted(.currency(code: "CNY")))")
                Text("Ruble: \(viewModel.rubleValue.formatted(.currency(code: "RUB")))")
                Text("Rupee: \(viewModel.rupeeValue.formatted(.currency(code: "INR")))")
            }
            .navigationTitle(Text("Currency Converter"))
            .toolbar {
                ToolbarItem(placement: .keyboard) {
                    Spacer()
                    Button("Done") {
                        isFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    CurrencyConverterView(viewModel: CurrencyController())
}
