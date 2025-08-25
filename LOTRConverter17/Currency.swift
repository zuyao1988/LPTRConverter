//
//  Currency.swift
//  LOTRConverter17
//
//  Created by tyaolee on 25/8/2025.
//

import SwiftUI

enum Currency: Double, CaseIterable, Identifiable, Codable {
    
    case copperPenny = 6400
    case copperPiece = 3200
    case silverPenny = 64
    case silverPiece = 16
    case goldPenny = 4
    case goldPiece = 1

    //Identifiable must be unique, can use one of these
//    var id: Double { rawValue }
//    var id: Currency { self }

    var id: String {
        name
    }

    var image: ImageResource {
        switch  self {
        case .copperPenny:
                .copperpenny
        case .copperPiece:
                .copperpiece
        case .silverPenny:
                .silverpenny
        case .silverPiece:
                .silverpiece
        case .goldPenny:
                .goldpenny
        case .goldPiece:
                .goldpiece
        }
    }
    
    var name: String {
        switch self {
        case .copperPenny:
            "Copper Penny"
        case .copperPiece:
            "Copper Piece"
        case .silverPenny:
            "Silver Penny"
        case .silverPiece:
            "Silver Piece"
        case .goldPenny:
            "Gold Penny"
        case .goldPiece:
            "Gold Piece"
        }
    }

    func convert(_ amountString: String, to currency: Currency) -> String {
        guard let doubleAmount = Double(amountString)  else {
            return ""
        }

        let convertedAmount = (doubleAmount / self.rawValue) * currency.rawValue

        return String(format: "%.2f", convertedAmount)
    }
}
