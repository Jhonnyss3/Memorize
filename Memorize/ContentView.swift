//
//  ContentView.swift
//  Memorize
//
//  Created by João Pedro Dantas Sanglard on 21/11/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        // Array
        let emojis = ["💢","🤡","👻","👽"]
        HStack {
            //Call Array with ForEach
            ForEach(emojis.indices, id: \.self) { index in
                CardView(content: emojis[index])
            }
        }
        .foregroundColor(.orange)
        .padding()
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
            if isFaceUp {
                base.fill(.white)
                base.strokeBorder(lineWidth:2)
                Text(content).font(.largeTitle)
            } else {
                RoundedRectangle(cornerRadius: 12)
            }
        }
        .onTapGesture {
            isFaceUp.toggle()
        }
    }
}

#Preview {
    ContentView()
}
