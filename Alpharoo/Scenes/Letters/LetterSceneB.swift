//
//  LetterSceneB.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 24/06/25.
//

import SpriteKit

class LetterSceneB: SKScene {
    override func didMove(to view: SKView) {
        backgroundColor = .white
        scaleMode = .aspectFill

        // MARK: - Background Laut
        let bg = SKSpriteNode(imageNamed: "backgroundB")
        bg.position = CGPoint(x: size.width / 2, y: size.height / 2)
        bg.size = size
        bg.zPosition = -10
        addChild(bg)

        // MARK: - Matahari
        let sun = SKSpriteNode(imageNamed: "sun")
        sun.setScale(0.3)
        sun.position = CGPoint(x: 140, y: size.height - 120)
        sun.zPosition = -4
        addChild(sun)

        // MARK: - Awan
        let cloud = SKSpriteNode(imageNamed: "cloudB")
        cloud.setScale(0.9)
        cloud.alpha = 0.2
        cloud.position = CGPoint(x: size.width / 1.4 , y: size.height - 180)
        cloud.zPosition = -5
        addChild(cloud)

        // MARK: - Huruf Bb
        let letter = SKSpriteNode(imageNamed: "Bb_text")
        letter.setScale(0.32)
        letter.position = CGPoint(x: size.width * 0.7, y: size.height / 1.8)
        letter.zPosition = 0
        addChild(letter)

        // MARK: - Boat Merah
        let redBoat = SKSpriteNode(imageNamed: "red_boat")
        redBoat.setScale(0.38)
        redBoat.position = CGPoint(x: size.width * 0.23, y: 176)
        redBoat.zPosition = 1
        addChild(redBoat)

        // MARK: - Splash Red Boat
        let splash1 = SKSpriteNode(imageNamed: "splash_boat1")
        splash1.setScale(0.3)
        splash1.position = CGPoint(x: redBoat.position.x - 27, y: redBoat.position.y - 35)
        splash1.zPosition = 2
        addChild(splash1)

        // MARK: - Boat Biru
        let blueBoat = SKSpriteNode(imageNamed: "blue_boat")
        blueBoat.setScale(0.28)
        blueBoat.position = CGPoint(x: size.width * 0.90, y: 130)
        blueBoat.zPosition = 1
        addChild(blueBoat)

        // MARK: - Splash Blue Boat
        let splash2 = SKSpriteNode(imageNamed: "splash_boat2")
        splash2.setScale(0.36)
        splash2.position = CGPoint(x: blueBoat.position.x, y: blueBoat.position.y - 37)
        splash2.zPosition = 2
        addChild(splash2)

        // MARK: - Teks "BOAT"
        let bubble = SKSpriteNode(imageNamed: "boat_text")
        bubble.setScale(0.35)
        bubble.position = CGPoint(x: redBoat.position.x + 0, y: redBoat.position.y + 106)
        bubble.zPosition = 2
        addChild(bubble)

        // MARK: - Animasi Naik-Turun Boat
        let floatUp = SKAction.moveBy(x: 0, y: 12, duration: 1.5)
        let floatDown = floatUp.reversed()
        let float = SKAction.repeatForever(SKAction.sequence([floatUp, floatDown]))

        redBoat.run(float)
        blueBoat.run(float)

        splash1.run(float)
        splash2.run(float)
        bubble.run(float)
    }
}
