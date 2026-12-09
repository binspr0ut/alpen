//
//  LetterPracticeWrapper.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
//

//
//  LetterPracticeWrapper.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
//

import PencilKit
import SpriteKit
import SwiftUI

struct LetterPracticeWrapper: View {
    @State private var canvasView = PKCanvasView()
    @Environment(\.dismiss) var dismiss
    @State private var showTutorial = true
    @State private var clearTrigger = 0
    let letter: Letter

    @State private var showPopup = false
    @State private var shouldClearCanvas = false

    var body: some View {
        let gifPosition: CGPoint = {
            switch letter.character {
            case "A":
                return CGPoint(x: 790, y: 300)
            case "B":
                return CGPoint(x: 840, y: 300)
            case "C":
                return CGPoint(x: 790, y: 340)
            default:
                return CGPoint(x: 850, y: 350)
            }
        }()

        let gifSize: CGSize = {
            switch letter.character {
            case "C":
                return CGSize(width: 450, height: 450)
            default:
                return CGSize(width: 620, height: 620)
            }
        }()

        ZStack {
            SpriteView(scene: {
                switch letter.character {
                case "A": return LetterSceneA(size: CGSize(width: 1024, height: 768))
                case "B": return LetterSceneB(size: CGSize(width: 1024, height: 768))
                case "C": return LetterSceneC(size: CGSize(width: 1024, height: 768))
                default: return LetterPracticeScene(letter: letter)
                }
            }())
                .ignoresSafeArea()

            DrawingCanvas(canvasView: $canvasView) {
                recognizeText(canvasView: canvasView, target: letter.target, alternateTarget: letter.alternateTarget) { isMatched in
                    if isMatched {
                        withAnimation { showPopup = true }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                            GameProgressManager.shared.markCompleted(letter.character)
                            GameProgressManager.shared.unlockNextLetter(after: letter.character)
                            dismiss()
                        }
                    }
                }
            }.frame(width: 700, height: 450)
                .position(x: 800, y: 330)
                .zIndex(1)

            // ❗️GIF Tutorial muncul di bawah zIndex 2 agar tracing tetap bisa dilakukan di atasnya
            if showTutorial {
                GIFView(gifName: letter.character)
                    .frame(width: gifSize.width, height: gifSize.height)
                    .position(gifPosition)
                    .transition(.opacity)
                    .opacity(0.2)
                    .zIndex(2)
                    .allowsHitTesting(false) // ⬅️ ini penting agar tidak menghalangi tracing
            }

            // Tombol restart
            VStack {
                HStack {
                    Spacer()
                    Button(action: {
                        canvasView.drawing = PKDrawing()
                    }) {
                        Image("restart")
                            .resizable()
                            .frame(width: 60, height: 60)
                            .padding()
                    }
                    .padding()
                }
                Spacer()
            }
            .zIndex(3)

            // Pop-up selesai
            if showPopup {
                ZStack {
                    Image("overlay")
                        .resizable()
                        .ignoresSafeArea()
                    Image("overlay")
                        .resizable()
                        .ignoresSafeArea()

                    VStack(spacing: 24) {
                        Image("great_job")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 500)
                    }
                }
                .transition(.opacity)
                .zIndex(4)
            }
        }
    }
}

#Preview {
    LetterPracticeWrapper(letter: Letter(character: "B", target: "Aa", alternateTarget: "Aa", status: .unlocked))
}
