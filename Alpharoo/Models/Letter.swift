//
//  Letter.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
//

import Foundation

struct Letter: Identifiable, Codable, Hashable {
    var id: String { character }
    let character: String
    var target: String
    var alternateTarget: String
    var status: LetterStatus
}

enum LetterStatus: String, Codable {
    case locked
    case unlocked
    case completed
}
