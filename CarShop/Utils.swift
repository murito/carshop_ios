//
//  Utils.swift
//  CarShop
//
//  Created by Francisco Alcalá on 11/11/25.
//

import Foundation

func currencyFormat(value: Double) -> String{
    let usCurrencyFormatter = NumberFormatter()
    usCurrencyFormatter.numberStyle = .currency
    usCurrencyFormatter.locale = Locale(identifier: "en_US")
    
    var result: String = ""
    if let usFormatted = usCurrencyFormatter.string(from: NSNumber(value: value)) {
        result = "\n\(usFormatted)"
    }
    
    return result
}

func mileageFormat(mileage: Double) -> String{
    let numberFormatter = NumberFormatter()
    numberFormatter.numberStyle = .decimal // Enables thousands separators
    numberFormatter.usesGroupingSeparator = true // Explicitly use grouping separator
    numberFormatter.maximumFractionDigits = 2 // Control decimal places
    numberFormatter.locale = Locale.current // Use the current user's locale

    var res = ""
    if let formattedNumber = numberFormatter.string(from: NSNumber(value: mileage)) {
        let formattedMileage = "\(formattedNumber) km"
        res = formattedMileage
    }
    
    return res
}
