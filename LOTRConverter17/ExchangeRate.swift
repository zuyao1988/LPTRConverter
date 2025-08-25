//
//  ExchangeRate.swift
//  LOTRConverter17
//
//  Created by tyaolee on 19/6/2024.
//

import SwiftUI


struct ExchangeRate: View {
    let leftImage: ImageResource
    let descText: String
    let rightImage: ImageResource
    
    
    var body: some View {
        HStack {
            // left currency img
            Image(leftImage)
                .resizable()
                .scaledToFit()
                .frame(height: 33)
            // exchange rate text
            Text(descText)
            // right currency img
            Image(rightImage)
                .resizable()
                .scaledToFit()
                .frame(height: 33)
        }
    }
}

#Preview {
    ExchangeRate(leftImage: .goldpenny, descText: "1 Gold Piece = 4 Gold Pennies", rightImage: .goldpiece)
}
