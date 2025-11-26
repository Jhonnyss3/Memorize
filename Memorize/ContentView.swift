//
//  ContentView.swift
//  Memorize
//
//  Created by João Pedro Dantas Sanglard on 21/11/25.
//

import SwiftUI

struct ContentView: View {
    
    //Card Count for the Buttons - @State flexibiliza as views que precisam ter alterações
    @State var cardCount: Int = 4
    
    // Array
    let emojis = ["💢","🤡","👻","👽","🎃","🧟‍♂️","🧟‍♀️","👹"]
    
    var body: some View {
        
        VStack {
            ScrollView{
                cards
            }
            Spacer()
            cardCountAdjusters
        }
        .padding()
    }
        
    var cards: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 120,))]) {
            //Call Array with ForEach - cardCount muda dinamicamente conforme se vai clicando nos botões, por isso não chamar pelo indice
            ForEach(0..<cardCount, id: \.self) { index in
                CardView(content: emojis[index])
                    .aspectRatio(2/3, contentMode: .fit)
            }
        }
        .foregroundColor(.orange)
    }
    
    var cardCountAdjusters: some View {
        HStack {
            cardRemover
            // View to get space
            Spacer()
            cardAdder
            
        }
        .imageScale(.large)
        .font(.largeTitle)
    }
    
    func cardCountAdjuster(by offset: Int, symbol: String) -> some View {
        Button(action: {
            cardCount += offset
        }, label: {
            Image(systemName: symbol)
        })
        .disabled(cardCount + offset < 1 || cardCount + offset > emojis.count)
    }
    
    var cardRemover: some View {
        cardCountAdjuster(by:-1, symbol: "rectangle.stack.badge.minus.fill")
    }
    
    var cardAdder: some View {
        cardCountAdjuster(by:+1, symbol: "rectangle.stack.badge.plus.fill")
    }
}

struct CardView: View {
    // Fixed ArrayType
    let content: String
    @State var isFaceUp = false
    
    var body: some View {
        ZStack {
            // Type Inference
            let base = RoundedRectangle(cornerRadius: 12)
            Group{
                base.fill(.white)
                base.strokeBorder(lineWidth:2)
                Text(content).font(.largeTitle)
            }
            .opacity(isFaceUp ? 1 : 0)
            base.fill().opacity(isFaceUp ? 0 : 1)
        }
        .onTapGesture {
            isFaceUp.toggle()
        }
        
    }
}

#Preview {
    ContentView()
}
