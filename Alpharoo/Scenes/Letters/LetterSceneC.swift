//
//  LetterSceneC.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 23/06/25.
//

import SpriteKit

class LetterSceneC: SKScene {
    override func didMove(to view: SKView) {
        backgroundColor = .white
        scaleMode = .resizeFill

        // MARK: - Background (pasir)
        let background = SKSpriteNode(imageNamed: "backgroundC")
        background.position = CGPoint(x: size.width / 2, y: size.height / 1.71)
        background.zPosition = -10
        background.size = size
        addChild(background)

        // MARK: - Wave (ombak)
        let wave = SKSpriteNode(imageNamed: "wave")
        wave.setScale(0.4)
        wave.anchorPoint = CGPoint(x: 0, y: 0) // bawah kiri
        wave.position = CGPoint(x: -80, y: 0)
        wave.zPosition = -4
        addChild(wave)
        
        let moveLeft = SKAction.moveBy(x: -20, y: -15, duration: 2.5)
        let moveRight = SKAction.moveBy(x: 20, y: 15, duration: 2.5)
        let sequence = SKAction.sequence([moveLeft, moveRight])
        let repeatForever = SKAction.repeatForever(sequence)
        wave.run(repeatForever)

        // MARK: - Huruf C (untuk tracing)
        let letterC = SKSpriteNode(imageNamed: "Cc")
        letterC.setScale(0.38)
        letterC.position = CGPoint(x: size.width / 1.5, y: size.height / 2)
        letterC.zPosition = 0
        addChild(letterC)

        // MARK: - Crab (karakter)
        let crab = SKSpriteNode(imageNamed: "crab")
        crab.setScale(0.5)
        crab.position = CGPoint(x: 200, y: 380)
        crab.zPosition = 1
        addChild(crab)

        // MARK: - Label CRAB
        let crabLabel = SKSpriteNode(imageNamed: "text_crab")
        crabLabel.setScale(0.4)
        crabLabel.position = CGPoint(x: crab.position.x + -80, y: crab.position.y + 190)
        crabLabel.zPosition = 1
        addChild(crabLabel)
    }
}
