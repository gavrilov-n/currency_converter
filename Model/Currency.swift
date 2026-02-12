import Foundation

enum Rate {
    static let usd: Decimal = 1.191
    static let yuan: Decimal = 8.23
    static let ruble: Decimal = 91.95
    static let rupee: Decimal = 0.0093
}

struct Currency {
    
    var currencyCode: String = "EUR"
    var amount: Decimal = 1.0
}
