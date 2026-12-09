//
//  LetterMapScene.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 24/06/25.
//

import SpriteKit

class LetterMapScene: SKScene {
    override func didMove(to view: SKView) {
        backgroundColor = .white
        scaleMode = .aspectFill
        
        // MARK: - Background
        let background = SKSpriteNode(imageNamed: "backgroundLetterMap")
        background.position = CGPoint(x: size.width / 2, y: size.height / 2)
        background.size = size
        background.zPosition = -1
        addChild(background)
        
        
        // MARK: - Waves
        let waveTop = SKSpriteNode(imageNamed: "wave_atas")
        waveTop.setScale(11.5)
        waveTop.position = CGPoint(x: size.width - 20, y: size.height - 120)
        waveTop.zPosition = 0
        addChild(waveTop)
        
        let waveBottom = SKSpriteNode(imageNamed: "wave_bawah")
        waveBottom.setScale(11.5)
        waveBottom.position = CGPoint(x: 80, y: 80)
        waveBottom.zPosition = 0
        addChild(waveBottom)
    }
}
