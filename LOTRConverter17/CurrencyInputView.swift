//
//  CurrencyInputView.swift
//  LOTRConverter17
//
//  Created by tyaolee on 25/8/2025.
//

import SwiftUI
import TipKit


// challenges 4, not in use
struct CurrencyInputView: View {
    @Binding var currency: Currency
    @Binding var amount: String
    
    var shouldShowTip: Bool
    
    @FocusState.Binding var isFocused: Bool
    @State var showSelectCurrency = false
    
    let currencyTip = CurrencyTip()

    var body: some View {
        VStack {
            if shouldShowTip {
                HStack {
                    //currency image
                    Image(currency.image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 33)
                    
                    // currency text
                    Text(currency.name)
                        .font(.headline)
                        .foregroundStyle(.white)
                    
                }
                .padding(.bottom, -5)
                .onTapGesture {
                    showSelectCurrency.toggle()
                    currencyTip.invalidate(reason: .actionPerformed)
                }
                .popoverTip(currencyTip, arrowEdge: .bottom)
            } else {
                HStack {
                    //currency image
                    Image(currency.image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 33)
                    
                    // currency text
                    Text(currency.name)
                        .font(.headline)
                        .foregroundStyle(.white)
                    
                }
                .padding(.bottom, -5)
                .onTapGesture {
                    showSelectCurrency.toggle()
                    currencyTip.invalidate(reason: .actionPerformed)
                }
            }
            

            //textfield
            TextField("Amount", text: $amount)
                .textFieldStyle(.roundedBorder)
                .padding([.leading, .trailing])
                .focused($isFocused)
        }
        .task {
            try? Tips.configure()
        }
    }
}

#Preview {
    @Previewable @State var currency: Currency = .copperPenny
    @Previewable @State var amount = "10"
    @Previewable @FocusState var isTyping
    CurrencyInputView(currency: $currency, amount: $amount, shouldShowTip: true, isFocused: $isTyping)
}
