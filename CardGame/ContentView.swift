//
//  ContentView.swift
//  CardGame
//
//  Created by Oscar De Villiers on 2026/03/31.
//

import SwiftUI

struct ContentView: View {
    @State private var cards: [Card] = []
    var card: Card = Card(suit: .spades, rank: .ace)
    
    var body: some View {
        VStack {
            ScrollView(.vertical) {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 50))]) {
                    ForEach(cards) { card in
                        ZStack {
                            RoundedRectangle(cornerRadius: 5)
                                .foregroundStyle(.white)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 5)
                                        .stroke(.gray, lineWidth: 2)
                                }
                            
                            Text("\(card.suit.rawValue)\(card.rank.type)")
                                .font(.system(size: 20))
                                .minimumScaleFactor(0.5)
                                .lineLimit(1)
                        }
                        .frame(width: 50, height: 75)
                    }
                }
            }
        }
        .padding()
        .onAppear {
            // Make sure you don't create the card deck if there is already something in the deck:
            guard cards.isEmpty else { return } // if .onAppear is triggered after cards have been created
            
            for rank in Rank.allCases {
                for suit in Suits.allCases {
                    self.cards.append(Card(suit: suit, rank: rank))
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
