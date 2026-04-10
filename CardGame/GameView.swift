//
//  GameView.swift
//  CardGame
//
//  Created by Oscar De Villiers on 2026/03/31.
//

import SwiftUI

struct GameView: View {
    @State private var cards: [Card] = []
    @State var player1Cards: [Card] = []
    @State private var selectedCard: Card = Card(suit: .spades, rank: .ace) // value doesn't matter - we'll change this in .onAppear when we pick our first random card.
    
    
    var body: some View {
        VStack {
            ScrollView(.vertical) {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 50))]) {
                    ForEach(cards) { card in
                        CardView(card: card, fontSize: 20, cardWidth: 50, cardHeight: 75)
                    }
                }
            }
            CardView(card: selectedCard, fontSize: 50, cardWidth: 100, cardHeight: 150)
            ScrollView(.vertical) {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 66))]) {
                    ForEach(player1Cards) { playerCard in
                        CardView(card: playerCard, fontSize: 20, cardWidth: 66, cardHeight: 100)
                            .onTapGesture {
                                if playerCard.suit == selectedCard.suit || playerCard.type == selectedCard.type {
                                    // Find tapped card in the player1CardsArray
                                    if let selectedIndex = player1Cards.firstIndex(where: { $0.id == playerCard.id }) {
                                        selectedCard = player1Cards.remove(at: selectedIndex)
                                    }
                                }
                            }
                    }
                }
            }
            
            Button("Pick a Card") {
                guard !cards.isEmpty else { return } // Make sure cards array isn't empty
                let randomIndex = Int.random(in: 0...cards.count-1)
                player1Cards.insert(cards.remove(at: randomIndex), at: 0)
            }
            .buttonStyle(.glassProminent)
            .font(.title2)
            .tint(.red)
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
            
            cards.shuffle() // shuffles the deck
            
            selectedCard = cards.removeFirst() // picks "random" card from first card
            
            // Deal 5 cards
            for _ in 0..<5 {
                player1Cards.append(cards.removeFirst())
            }
            
        }
    }
}

#Preview {
    GameView()
}
