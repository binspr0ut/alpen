//
//  LetterSceneA.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 22/06/25.
//

import SpriteKit

class LetterSceneA: SKScene {
    override func didMove(to view: SKView) {
        backgroundColor = .white
        scaleMode = .aspectFill

        // MARK: - Background
        let bg = SKSpriteNode(imageNamed: "background")
        bg.position = CGPoint(x: size.width / 2, y: size.height / 2)
        bg.zPosition = -10
        bg.size = size
        addChild(bg)

        // MARK: - Bukit
        let bukit1 = SKSpriteNode(imageNamed: "bukit1")
        bukit1.setScale(0.4)
        bukit1.position = CGPoint(x: size.width * 0.5, y: bukit1.size.height / 2.4) // bawah layar
        bukit1.zPosition = -4
        addChild(bukit1)

        let bukit2 = SKSpriteNode(imageNamed: "bukit2")
        bukit2.setScale(0.4)
        bukit2.position = CGPoint(
            x: size.width * 0.35,
            y: bukit1.position.y + 100 // lebih tinggi sedikit
        )
        bukit2.zPosition = -5 // di belakang bukit1
        addChild(bukit2)

        // MARK: - Awan
        let awan = SKSpriteNode(imageNamed: "awan")
        awan.setScale(0.4)
        awan.position = CGPoint(x: size.width / 2, y: size.height - 140)
        awan.zPosition = -3
        addChild(awan)
        
        // awan yg berbentuk hatii huuu
        let moveLeft = SKAction.moveBy(x: -20, y: -15, duration: 2.5)
        let moveRight = SKAction.moveBy(x: 20, y: 15, duration: 2.5)
        let sequence = SKAction.sequence([moveLeft, moveRight])
        let repeatForever = SKAction.repeatForever(sequence)
        awan.run(repeatForever)

        // MARK: - Huruf A (gambar untuk tracing)
        let hurufA = SKSpriteNode(imageNamed: "Aa_size2")
        hurufA.position = CGPoint(x: size.width / 1.5, y: size.height / 2 + 40)
        hurufA.zPosition = 0
        hurufA.setScale(0.37)
        addChild(hurufA)

        // MARK: - Karakter Alpaca
        let alpaca = SKSpriteNode(imageNamed: "alpaca_img")
        alpaca.position = CGPoint(x: 190, y: 350)
        alpaca.zPosition = 1
        alpaca.setScale(0.43)
        addChild(alpaca)

        // MARK: - Teks Alpaca
        let bubble = SKSpriteNode(imageNamed: "alpaca_text")
        bubble.position = CGPoint(x: 170, y: 140)
        bubble.zPosition = 1
        bubble.setScale(0.4)
        addChild(bubble)
    }
}
