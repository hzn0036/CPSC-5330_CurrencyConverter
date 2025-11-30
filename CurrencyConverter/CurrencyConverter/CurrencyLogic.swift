//
//  CurrencyLogic.swift
//  CurrencyConverter
//
//  Created by Heather Nichols on 11/25/25.
//
import Foundation

struct CurrencyLogic {
    
    func convertToFranc(_ amount: Double) -> Float {
        return Float(amount) * 0.85
    }
    
    func convertToCanadian(_ amount: Double) -> Float {
        return Float(amount) * 1.37
    }
    
    func convertToEuro(_ amount: Double) -> Float {
        return Float(amount) * 0.92
    }
    
    func convertToYen(_ amount: Double) -> Float {
        return Float(amount) * 152.30
    }
}
