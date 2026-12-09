//
//  LetterPracticeScene.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
//

import SpriteKit

class LetterPracticeScene: SKScene {
    let letter: Letter

    init(letter: Letter) {
        self.letter = letter
        super.init(size: CGSize(width: 1024, height: 768))
        scaleMode = .resizeFill
        backgroundColor = .white
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func didMove(to view: SKView) {
        // Tampilkan huruf besar sebagai panduan
        let label = SKLabelNode(text: letter.character)
        label.fontSize = 300
        label.fontName = "HelveticaNeue-Bold"
        label.fontColor = .gray
        label.position = CGPoint(x: size.width / 2, y: size.height / 2)
        label.alpha = 0.3
        addChild(label)
    }
}
