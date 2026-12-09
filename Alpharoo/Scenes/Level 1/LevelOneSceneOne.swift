//
//  Level1.swift
//  Alpharoo
//
//  Created by Mahardika Putra Wardhana on 23/06/25.
//

import SpriteKit

enum StageType: CaseIterable {
    case fish
    case crab
}

class LevelOneSceneOne: SKScene {
    var fish1: SKSpriteNode
    var fish2: SKSpriteNode
    var background: SKSpriteNode
    var wave: SKSpriteNode
    var coral: SKSpriteNode
    var fishBackground: SKSpriteNode

    override init(size: CGSize) {
        background = SKSpriteNode(imageNamed: "background")
        background.position = CGPoint(x: size.width / 2, y: size.height / 2)
        background.scale(to: CGSize(width: size.width, height: size.height))
        background.zPosition = -2

        wave = SKSpriteNode(imageNamed: "wave_shadow")
        wave.position = CGPoint(x: size.width / 2, y: size.height / 2)
        wave.scale(to: CGSize(width: size.width, height: size.height))
        wave.zPosition = -1

        coral = SKSpriteNode(imageNamed: "coral")
        coral.position = CGPoint(x: size.width / 2, y: size.height / 2 - 100)
        coral.scale(to: CGSize(width: size.width, height: size.height))
        coral.zPosition = -1

        fishBackground = SKSpriteNode(imageNamed: "fish_bg")
        fishBackground.position = CGPoint(x: size.width / 2, y: size.height - 200)
        fishBackground.scale(to: CGSize(width: size.width / 4, height: size.height / 4))
        fishBackground.alpha = 0.5
        fishBackground.zPosition = -1

        fish1 = SKSpriteNode(imageNamed: "fish_1")
        fish1.position = CGPoint(x: size.width / 2 - 150, y: size.height / 2)
        fish1.scale(to: CGSize(width: size.width / 4, height: size.height / 4))
        fish1.zPosition = 0

        fish2 = SKSpriteNode(imageNamed: "fish_2")
        fish2.position = CGPoint(x: fish1.position.x + 350, y: fish1.position.y)
        fish2.scale(to: CGSize(width: size.width / 6, height: size.height / 6))
        fish2.zPosition = 0

        super.init(size: size)
        addChild(background)
        addChild(wave)
        addChild(coral)
        addChild(fishBackground)
        addChild(fish1)
        addChild(fish2)
        scaleMode = .resizeFill

        animateFish()
        animateFish1()
        animateFish2()
        animateWave()

        // Bubble loop
        for _ in 0 ..< 5 {
            animateBubbleFish1(near: fish1, delay: Double.random(in: 0.0...2.0))
            animateBubbleFish2(near: fish2, delay: Double.random(in: 0.0...2.0))
        }
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func animateWave() {
        let moveUp = SKAction.moveBy(x: 0, y: 20, duration: 1.0)
        let moveDown = SKAction.moveBy(x: 0, y: -20, duration: 1.0)
        let sequence = SKAction.sequence([moveUp, moveDown])
        let loop = SKAction.repeatForever(sequence)
        wave.run(loop)
    }

    private func animateFish1() {
        let moveUp = SKAction.moveBy(x: 0, y: 20, duration: 2.0)
        let moveDown = SKAction.moveBy(x: 0, y: -20, duration: 2.0)
        let sequence = SKAction.sequence([moveUp, moveDown])
        let loop = SKAction.repeatForever(sequence)
        fish1.run(loop)
    }

    private func animateFish2() {
        let moveUp = SKAction.moveBy(x: 0, y: 15, duration: 1.5)
        let moveDown = SKAction.moveBy(x: 0, y: -15, duration: 1.5)
        let sequence = SKAction.sequence([moveUp, moveDown])
        let loop = SKAction.repeatForever(sequence)
        fish2.run(loop)
    }

    private func animateFish() {
        let fishWidth = fishBackground.size.width
        let yPos = fishBackground.position.y

        let leftOffScreenX = -fishWidth / 2
        let rightOffScreenX = size.width + fishWidth / 2

        fishBackground.position = CGPoint(x: leftOffScreenX, y: yPos)
        fishBackground.alpha = 0.5
        fishBackground.xScale = 1.0

        let fadeIn = SKAction.fadeAlpha(to: 0.5, duration: 0.5)
        let moveRight = SKAction.moveTo(x: rightOffScreenX, duration: 10.0)
        let fadeOut = SKAction.fadeAlpha(to: 0.0, duration: 0.5)

        let flipLeft = SKAction.scaleX(to: -1.0, duration: 0.0)
        let resetLeft = SKAction.run {
            self.fishBackground.position = CGPoint(x: rightOffScreenX, y: yPos)
        }

        let moveLeft = SKAction.moveTo(x: leftOffScreenX, duration: 10.0)
        let flipRight = SKAction.scaleX(to: 1.0, duration: 0.0)
        let resetRight = SKAction.run {
            self.fishBackground.position = CGPoint(x: leftOffScreenX, y: yPos)
        }

        let sequence = SKAction.sequence([
            fadeIn,
            moveRight,
            fadeOut,
            flipLeft,
            resetLeft,
            fadeIn,
            moveLeft,
            fadeOut,
            flipRight,
            resetRight
        ])

        fishBackground.run(SKAction.repeatForever(sequence))
    }

    private func animateBubbleFish1(near fish: SKSpriteNode, delay: TimeInterval = 0.0) {
        let bubble = SKSpriteNode(imageNamed: "bubble1")
        bubble.setScale(0.5)
        bubble.alpha = 0.0
        bubble.zPosition = 1

        let xOffset = CGFloat.random(in: -30...30)
        let yOffset = CGFloat.random(in: -20...20)
        bubble.position = CGPoint(x: fish.position.x - 140 + xOffset, y: fish.position.y + yOffset)

        addChild(bubble)

        let fadeIn = SKAction.fadeAlpha(to: 0.5, duration: 0.3)
        let moveUp = SKAction.moveBy(x: 0, y: 40, duration: 1.0)
        let scaleUp = SKAction.scale(to: 0.4, duration: 1.0)
        let fadeOut = SKAction.fadeOut(withDuration: 0.3)
        let remove = SKAction.removeFromParent()

        let pop = SKAction.group([moveUp, scaleUp])
        let full = SKAction.sequence([fadeIn, pop, fadeOut, remove])

        let wait = SKAction.wait(forDuration: delay)
        let loop = SKAction.sequence([wait, full, SKAction.run {
            self.animateBubbleFish1(near: fish, delay: Double.random(in: 0.5...2.0))
        }])

        bubble.run(loop)
    }

    private func animateBubbleFish2(near fish: SKSpriteNode, delay: TimeInterval = 0.0) {
        let bubble = SKSpriteNode(imageNamed: "bubble1")
        bubble.setScale(0.5)
        bubble.alpha = 0.0
        bubble.zPosition = 1

        let xOffset = CGFloat.random(in: -30...30)
        let yOffset = CGFloat.random(in: -20...20)
        bubble.position = CGPoint(x: fish.position.x - 125 + xOffset, y: fish.position.y + yOffset)

        addChild(bubble)

        let fadeIn = SKAction.fadeAlpha(to: 0.5, duration: 0.3)
        let moveUp = SKAction.moveBy(x: 0, y: 40, duration: 1.0)
        let scaleUp = SKAction.scale(to: 0.4, duration: 1.0)
        let fadeOut = SKAction.fadeOut(withDuration: 0.3)
        let remove = SKAction.removeFromParent()

        let pop = SKAction.group([moveUp, scaleUp])
        let full = SKAction.sequence([fadeIn, pop, fadeOut, remove])

        let wait = SKAction.wait(forDuration: delay)
        let loop = SKAction.sequence([wait, full, SKAction.run {
            self.animateBubbleFish2(near: fish, delay: Double.random(in: 0.5...2.0))
        }])

        bubble.run(loop)
    }
}
