//
//  ContentView.swift
//  LOTRConverter17
//
//  Created by tyaolee on 12/6/2024.
//

import SwiftUI
import TipKit

struct ContentView: View {
    @State var showExchangeInfo = false
    @State var showSelectCurrency = false
    @State var xxx = false
    @State var leftAmount = ""
    @State var rightAmount = ""

    @State var leftCurrency = Currency.silverPiece
    @State var rightCurrency: Currency = .goldPiece

    @FocusState var leftTyping
    @FocusState var rightTyping
    
    let currencyTip = CurrencyTip()

    var body: some View {
        ZStack {
            //background image
            Image(.background)
                .resizable()
                .ignoresSafeArea()
            
            VStack {
                //prancing pony image
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                    
                
                //currency exchange text
                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                
                // Currency conversion section
                HStack {
                    
                    //Left conversion section
                    VStack {
                        HStack {
                            //currency image
                            Image(leftCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 33)
                            
                            // currency text
                            Text(leftCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                            
                        }
                        .padding(.bottom, -5)
                        .onTapGesture {
                            showSelectCurrency.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        }
                        .popoverTip(currencyTip, arrowEdge: .bottom)

                        //textfield
                        TextField("Amount", text: $leftAmount)
                            .textFieldStyle(.roundedBorder)
                            .padding([.leading, .trailing])
                            .focused($leftTyping)
                    }
                    // equal sign
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                        .symbolEffect(.pulse)
                    
                    //right conversation section
                    VStack {
                        HStack {
                            // currency text
                            Text(rightCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                            
                            //currency image
                            Image(rightCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 33)
                        }
                        .padding(.bottom, -5)
                        .onTapGesture {
                            showSelectCurrency.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        }

                        //textfield
                        TextField("Amount", text: $rightAmount)
                            .textFieldStyle(.roundedBorder)
                            .multilineTextAlignment(.trailing)
                            .padding([.leading, .trailing])
                            .focused($rightTyping)
                    }
                }
                .padding()
                .background(.black.opacity(0.5))
                .clipShape(.capsule)
                .keyboardType(.decimalPad)
                
                Spacer()
                //info button
                HStack {
                    Spacer()
                    Button {
                        CustomFunction.getCSDSDomain("aaa", serviceName: "vv") { someString in
                            print("success: \(someString)")
                        } failure: { err in
                            print("error: \(err)")
                        }

                        showExchangeInfo.toggle()
//                        xxx.toggle()
                        print("showExchangeInfo \(showExchangeInfo)...\(xxx)")
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    }
                    .padding()
                }
            }
            .border(.blue)
        }
        .task {
            loadState()
            try? Tips.configure()
        }
        .onTapGesture {
            leftTyping = false
            rightTyping = false
        }
        .onChange(of: leftAmount) {
            if !leftTyping { return }
            rightAmount = leftCurrency.convert( leftAmount, to: rightCurrency)
            saveState()
        }
        .onChange(of: rightAmount) {
            if !rightTyping { return }
            leftAmount = rightCurrency.convert( rightAmount, to: leftCurrency)
            saveState()
        }
        .onChange(of: leftCurrency) {
            leftAmount = rightCurrency.convert( rightAmount, to: leftCurrency)
            saveState()
        }
        .onChange(of: rightCurrency) {
            rightAmount = leftCurrency.convert( leftAmount, to: rightCurrency)
            saveState()
        }
        .sheet(isPresented: $showExchangeInfo, onDismiss: {
            //Synchronization by .sheet: Crucially, when the sheet presentation system dismisses the view (regardless of how it was dismissed—swipe down, tapping an external "Done" button, or calling dismiss()), it automatically updates the bound state variable ($showExchangeInfo) to false. This is how the sheet modifier keeps its presentation state synchronized with the state variable.
            print("showExchangeInfo \(showExchangeInfo)...\(xxx)")
        }, content: {
            ExchangeInfo()
        })
//        .sheet(isPresented: $showSelectCurrency, onDismiss: {
//
//        }, content: {
//            SelectCurrency(topCurrency: $leftCurrency, bottomCurrency: $rightCurrency)
//        })
        .sheet(isPresented: $showSelectCurrency) {
            SelectCurrency(topCurrency: $leftCurrency, bottomCurrency: $rightCurrency)
        }
    }
    
    func saveState() {
        // Save
        let state = ConversionState(
            leftAmount: leftAmount,
            rightAmount: rightAmount,
            leftCurrency: leftCurrency,
            rightCurrency: rightCurrency
        )
        UserDefaultsManager.shared.saveState(state)
    }

    func loadState() {
        // Load
        if let loaded = UserDefaultsManager.shared.loadState() {
            leftAmount = loaded.leftAmount
            rightAmount = loaded.rightAmount
            leftCurrency = loaded.leftCurrency
            rightCurrency = loaded.rightCurrency
            print("Left: \(loaded.leftAmount) \(loaded.leftCurrency.name)")
            print("Right: \(loaded.rightAmount) \(loaded.rightCurrency.name)")
        }
    }
}

#Preview {
    ContentView()
}
