//
//  CardDataStructures.swift
//  CardGame
//
//  Created by Oscar De Villiers on 2026/03/31.
//

import Foundation

// A enum named Suits
enum Suits: String, CaseIterable {
    case spades = "♠️", hearts = "♥️", diamonds = "♦️", clubs = "♣️"
}

enum Rank: Int, CaseIterable {
    case ace = 1
    case two = 2
    case three = 3
    case four = 4
    case five = 5
    case six = 6
    case seven = 7
    case eight = 8
    case nine = 9
    case ten = 10
    case jack = 11
    case queen = 12
    case king = 13
    
    var type: String {
        switch self {
        case .ace: return "A"
        case .jack: return "J"
        case .queen: return "Q"
        case .king: return "K"
        default: return "\(self.rawValue)"
        }
    }
}

struct Card: Identifiable {
    let id = UUID().uuidString // creates a unique value each time a Card is created
    
    let suit: Suits
    let rank: Rank // no longer need value - its the rawValue of the Rank enum
    
    var type: String {rank.type}
    var value: Int {rank.rawValue}
    
    func printCard() { // returns nothing - void
        print("\(type)\(suit.rawValue) of \(value)")
    }
    
    var cardData: String { // returns a String
        return "\(type)\(suit.rawValue) of \(value)"
    }
}
