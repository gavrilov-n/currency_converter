import Foundation
import SwiftUI
import Combine


class CurrencyController: ObservableObject {
    @Published var currency: Currency
    
    init(currency: Currency = Currency()) {
        self.currency = currency
    }
    
    func changeValue(_ newValue: Decimal) -> Void {
        currency.amount = newValue
    }
    
    var usdValue: Decimal {
        currency.amount * Rate.usd
    }
    
    var yuanValue: Decimal {
        currency.amount * Rate.yuan
    }
    
    var rubleValue: Decimal {
        currency.amount * Rate.ruble
    }
    
    var rupeeValue: Decimal {
        currency.amount * Rate.rupee
    }
}

