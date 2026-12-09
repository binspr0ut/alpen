import PencilKit
import SpriteKit
import SwiftUI

struct LevelOne: View {
    @State private var canvasView = PKCanvasView()
    @State private var showPopup = false
    @State private var currentStageIndex = 0
    @StateObject private var sceneManager = SceneManager()
    @State private var fullText = "At the bottom of the sea, something swims fast and blows bubbles. It's a little friend with fins and shiny scales. It's a …"
    @State private var displayedText = ""
    @Environment(\.dismiss) private var dismiss
    @State private var isPressed = false
    @State private var viewID = UUID()

    private let sceneOne = LevelOneSceneOne(size: UIScreen.main.bounds.size)
    private let sceneTwo = LevelOneSceneTwo(size: UIScreen.main.bounds.size)

    private let stageTexts = [
        "At the bottom of the sea, something swims fast and blows bubbles. It's a little friend with fins and shiny scales. It's a …",
        "On the sandy shore, something walks sideways with big red claws. It hides behinds rocks and loves to dig in the sand. That's a ..."
    ]

    private let stages: [(stage: StageType, word: Word)] = [
        (.fish, Word(id: "Fish", word: "fish")),
        (.crab, Word(id: "Crab", word: "crab"))
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                SpriteView(scene: sceneManager.currentScene)
                    .id(sceneManager.sceneID)
                    .ignoresSafeArea()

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

                            Button(action: {
                                withAnimation {
                                    showPopup = false
                                }
                                canvasView.drawing = PKDrawing()

                                let nextIndex = currentStageIndex + 1

                                if nextIndex < stages.count {
                                    currentStageIndex = nextIndex
                                    let next = stages[currentStageIndex]
                                    fullText = stageTexts[currentStageIndex]
                                    startTypingEffect()

                                    sceneManager.updateScene(for: currentStageIndex, stage: next.stage)
                                } else {
                                    dismiss()
                                }
                            }) {
                                Image("button_next")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 300)
                                    .shadow(radius: 6)
                            }
                        }
                    }
                    .transition(.opacity)
                    .zIndex(3)
                }

                VStack {
                    Text(displayedText)
                        .multilineTextAlignment(.center)
                        .lineSpacing(8)
                        .font(.custom("Mang Gondrong", size: 32))
                        .foregroundColor(.blue)
                        .padding(.vertical, 40)
                        .padding(.horizontal, 32)
                        .frame(maxWidth: UIScreen.main.bounds.width * 0.85)
                        .cornerRadius(20)

                    Spacer()
                    ZStack(alignment: .bottomLeading) {
                        Image("paper")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(
                                width: UIScreen.main.bounds.width * 0.7,
                                height: UIScreen.main.bounds.height * 0.3
                            )

                        Text(stages[currentStageIndex].word.word)
                            .font(.custom("Mang Gondrong", size: 250))
                            .foregroundColor(.black.opacity(0.1))
                            .frame(
                                width: UIScreen.main.bounds.width * 0.7,
                                height: UIScreen.main.bounds.height * 0.3
                            )

                        DrawingCanvas(canvasView: $canvasView) {
                            recognizeText(canvasView: canvasView, target: stages[currentStageIndex].word.word, alternateTarget: stages[currentStageIndex].word.id) { isMatched in
                                if isMatched {
                                    withAnimation {
                                        showPopup = true
                                    }
                                }
                            }
                        }
                        .frame(
                            width: UIScreen.main.bounds.width * 0.7,
                            height: UIScreen.main.bounds.height * 0.3
                        )

                        Button(action: {
                            withAnimation(.easeInOut(duration: 0.1)) {
                                isPressed = true
                                canvasView.drawing = PKDrawing()
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                                withAnimation {
                                    isPressed = false
                                }
                            }

                            for family in UIFont.familyNames.sorted() {
                                let names = UIFont.fontNames(forFamilyName: family)
                                print("Family: \(family) Font names: \(names)")
                            }

                        }) {
                            Image("restart")
                                .resizable()
                                .scaledToFit()
                                .frame(width: UIScreen.main.bounds.width * 0.1, height: UIScreen.main.bounds.height * 0.1)
                                .scaleEffect(isPressed ? 0.9 : 1.0)
                                .background(.white.opacity(0.8))
                                .clipShape(Circle())
                                .shadow(radius: 4)
                        }
                        .padding(12)
                    }
                }
                .padding(.top, 50)
                .zIndex(2)
            }
            .onAppear {
                canvasView.drawing = PKDrawing()
                sceneManager.updateScene(for: currentStageIndex, stage: stages[currentStageIndex].stage)
                startTypingEffect()
            }
        }
    }

    func startTypingEffect() {
        displayedText = ""
        var charIndex = 0.0
        for letter in fullText {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.03 * charIndex) {
                displayedText.append(letter)
            }
            charIndex += 1
        }
    }
}

#Preview {
    LevelOne()
}
