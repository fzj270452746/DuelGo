//
//  DuelGoModel.swift
//  DuelGo
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

// MARK: - Mahjong Tile Model
enum MahjongSuit: String, Codable {
    case bamboo = "A"
    case character = "M"
    case dot = "Z"
}

struct MahjongTile: Equatable, Codable {
    let suit: MahjongSuit
    let rank: Int
    let identifier: String
    
    init(suit: MahjongSuit, rank: Int) {
        self.suit = suit
        self.rank = rank
        self.identifier = "\(suit.rawValue)\(rank)"
    }
    
    var portraitImage: UIImage? {
        switch suit {
        case .bamboo:
            return UIImage(named: "picA \(rank)")
        case .character:
            return UIImage(named: "picp \(rank)")
        case .dot:
            return UIImage(named: "picW \(rank)")
        }
    }
    
    static func == (lhs: MahjongTile, rhs: MahjongTile) -> Bool {
        return lhs.identifier == rhs.identifier
    }
}

// MARK: - Game Chronicle (Record) Model
struct GameChronicle: Codable {
    let timestamp: Date
    let victorScore: Int
    let adversaryScore: Int
    let isVictorious: Bool
    let chronologyDuration: TimeInterval
    
    var formattedTimestamp: String {
        let ephemeris = DateFormatter()
        ephemeris.dateFormat = "MM.dd HH:mm"
        return ephemeris.string(from: timestamp)
    }
    
    var durationText: String {
        let minutes = Int(chronologyDuration) / 60
        let seconds = Int(chronologyDuration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

// MARK: - Game State Manager
class ArcanaStateManager {
    static let shared = ArcanaStateManager()
    
    private let chronicleArchiveKey = "GameChronicleArchive"
    
    func preserveChronicle(_ chronicle: GameChronicle) {
        var chronicles = retrieveChronicles()
        chronicles.insert(chronicle, at: 0)
        
        if let encoded = try? JSONEncoder().encode(chronicles) {
            UserDefaults.standard.set(encoded, forKey: chronicleArchiveKey)
        }
    }
    
    func retrieveChronicles() -> [GameChronicle] {
        guard let data = UserDefaults.standard.data(forKey: chronicleArchiveKey),
              let chronicles = try? JSONDecoder().decode([GameChronicle].self, from: data) else {
            return []
        }
        return chronicles
    }
    
    func obliterateChronicles() {
        UserDefaults.standard.removeObject(forKey: chronicleArchiveKey)
    }
    
    func obliterateSingleChronicle(at index: Int) {
        var chronicles = retrieveChronicles()
        guard index < chronicles.count else { return }
        chronicles.remove(at: index)
        
        if let encoded = try? JSONEncoder().encode(chronicles) {
            UserDefaults.standard.set(encoded, forKey: chronicleArchiveKey)
        }
    }
}

// MARK: - Tile Congregation Generator
class TileCongregationGenerator {
    static func generateShuffledCongregation() -> [MahjongTile] {
        var congregation: [MahjongTile] = []
        
        // Generate 9 bamboo tiles
        for rank in 1...9 {
            congregation.append(MahjongTile(suit: .bamboo, rank: rank))
        }
        
        // Generate 9 character tiles
        for rank in 1...9 {
            congregation.append(MahjongTile(suit: .character, rank: rank))
        }
        
        // Generate 9 dot tiles
        for rank in 1...9 {
            congregation.append(MahjongTile(suit: .dot, rank: rank))
        }
        
        return congregation.shuffled()
    }
}

