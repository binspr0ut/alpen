//
//  LetterMapView.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
// TAMPILAN PILIH LEVEL (MAP LETTER)

//
//  LetterMapView.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
// TAMPILAN PILIH LEVEL (MAP LETTER)

import SpriteKit
import SwiftUI

struct LetterMapView: View {
    @ObservedObject var progress = GameProgressManager.shared

    var body: some View {
        ZStack {
            // Background dari SpriteKit
            SpriteView(scene: LetterMapScene(size: CGSize(width: 1024, height: 768)))
                .ignoresSafeArea()

            // Tombol huruf A–C
            ForEach(progress.letters.prefix(3)) { letter in
                let customLetter = customLetterFor(letter)
                let isUnlocked = customLetter.status != .locked

                NavigationLink(
                    destination: LetterPracticeWrapper(letter: customLetter),
                    label: {
                        LetterNodeView(letter: customLetter)
                    }
                )
                .disabled(!isUnlocked)
                .position(letterPosition(for: customLetter.character))
            }
        }
    }

    func customLetterFor(_ letter: Letter) -> Letter {
        switch letter.character {
        case "A":
            return Letter(character: "A", target: "Aa", alternateTarget: "AA", status: letter.status)
        case "B":
            return Letter(character: "B", target: "Bb", alternateTarget: "BB", status: letter.status)
        case "C":
            return Letter(character: "C", target: "Cc", alternateTarget: "CC", status: letter.status)
        default:
            return letter
        }
    }

    func letterPosition(for char: String) -> CGPoint {
        switch char {
        case "A": return CGPoint(x: 290, y: 330)
        case "B": return CGPoint(x: 492, y: 500)
        case "C": return CGPoint(x: 492, y: 170)
        default: return .zero
        }
    }
}
