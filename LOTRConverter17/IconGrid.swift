//
//  IconGrid.swift
//  LOTRConverter17
//
//  Created by tyaolee on 19/6/2024.
//

import SwiftUI

struct IconGrid: View {
    @Binding var currency: Currency
    
    var body: some View {
        // Currency icons
        LazyVGrid(columns: [GridItem(), GridItem(), GridItem()]) {
            ForEach(Currency.allCases) { currency in
                if currency == self.currency {
                    CurrencyIcon(currencyImage: currency.image, currencyName: currency.name)
                        .shadow(color: .black, radius: 10)
                        .overlay {
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(lineWidth: 3)
                                .opacity(0.5)
                        }
                } else {
                    CurrencyIcon(currencyImage: currency.image, currencyName: currency.name)
                        .onTapGesture {
                            // when @State property wrapper value changed, it triggers the UI/screen refresh
                            
                            // You can achieve a dynamic, interactive UI in SwiftUI by using @State variables. When you tap a CurrencyIcon, its onTapGesture changes the value of the @State variable. This change automatically tells SwiftUI to re-evaluate and refresh the part of the UI that depends on that variable. SwiftUI is smart and efficient; it only updates the views that have actually changed, like adding the special selection design to the newly tapped icon, rather than rebuilding the entire screen from scratch.
                            self.currency = currency
                        }
                }
                
            }
        }
    }
}

#Preview {
    @Previewable @State var currency: Currency = .silverPiece
    IconGrid(currency: $currency)
}
