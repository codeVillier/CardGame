//
//  CardView.swift
//  CardGame
//
//  Created by Oscar De Villiers on 2026/04/01.
//

import SwiftUI

struct CardView: View {
    let card: Card
    let fontSize: CGFloat
    let cardWidth: CGFloat
    let cardHeight: CGFloat
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 5)
                .foregroundStyle(.white)
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(.gray, lineWidth: 2)
                }
            
            Text("\(card.suit.rawValue)\(card.rank.type)")
                .font(.system(size: fontSize))
                .minimumScaleFactor(0.5)
                .lineLimit(1)
        }
        .frame(width: cardWidth, height: cardHeight)
    }
}

#Preview {
    CardView(card: Card(suit: .spades, rank: .ace), fontSize: 50, cardWidth: 50, cardHeight: 75)
}
