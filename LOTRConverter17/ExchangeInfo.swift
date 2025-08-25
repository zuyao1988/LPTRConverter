//
//  ExchangeInfo.swift
//  LOTRConverter17
//
//  Created by tyaolee on 18/6/2024.
//

import SwiftUI

struct ExchangeInfo: View {
    // wrap property / property wrapper
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            //bg image
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack {
                //title
                Text("Exchange Rate")
                    .font(.largeTitle)
                    .tracking(3)
                
                //desc
                Text("Here at the Prancing Pony, we are happy to offer you a place where you can exchange all the known currencies in the entire world except one. We used to take Brandy Bucks, but after finding out that it was a person instead of a piece of paper, we realized it had no value to us. Below is a simple guide to our currency exchange rates:")
                    .font(.title2)
                    .padding()
                
                //exchange rate
                ExchangeRate(leftImage: .goldpiece, descText: "1 Gold Piece = 4 Gold Pennies", rightImage: .goldpenny)
                ExchangeRate(leftImage: .goldpenny, descText: "1 Gold Penny = 4 Silver Pieces", rightImage: .silverpiece)
                ExchangeRate(leftImage: .silverpiece, descText: "1 Silver Piece = 4 Silver Pennies", rightImage: .silverpenny)
                ExchangeRate(leftImage: .silverpenny, descText: "1 Silver Penny = 100 Copper Pennies", rightImage: .copperpenny)
                
                //done btn
                Button("Done") {
                    print(dismiss)
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown)
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
            }
            .foregroundStyle(.black)
        }
    }
}

#Preview {
    ExchangeInfo()
}
