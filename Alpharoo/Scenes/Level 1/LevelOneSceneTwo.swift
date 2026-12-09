//
//  Level1.swift
//  Alpharoo
//
//  Created by Mahardika Putra Wardhana on 23/06/25.
//
import SpriteKit

class LevelOneSceneTwo: SKScene {
    var crab1: SKSpriteNode
    var crab2: SKSpriteNode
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

        coral = SKSpriteNode(imageNamed: "crab_coral")
        coral.position = CGPoint(x: size.width / 2, y: size.height / 2 - 10)
        coral.scale(to: CGSize(width: size.width, height: size.height))
        coral.zPosition = -1

        fishBackground = SKSpriteNode(imageNamed: "fish_bg")
        fishBackground.position = CGPoint(x: size.width / 2, y: size.height - 200)
        fishBackground.scale(to: CGSize(width: size.width / 4, height: size.height / 4))
        fishBackground.zPosition = -1

        crab1 = SKSpriteNode(imageNamed: "crab_big")
        crab1.position = CGPoint(x: size.width / 2 - 100, y: size.height / 2)
        crab1.scale(to: CGSize(width: size.width / 4, height: size.height / 4))
        crab1.zPosition = 0

        crab2 = SKSpriteNode(imageNamed: "crab_small")
        crab2.position = CGPoint(x: crab1.position.x + 300, y: crab1.position.y - 50)
        crab2.scale(to: CGSize(width: size.width / 6, height: size.height / 6))
        crab2.zPosition = 0

        super.init(size: size)
        addChild(background)
        addChild(wave)
        addChild(coral)
        addChild(fishBackground)
        addChild(crab1)
        addChild(crab2)
        scaleMode = .resizeFill

        animateCrabTilt(node: crab1)
        animateCrabTilt1(node: crab2)
        animateWave()
        animateFish()
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func animateCrabTilt(node: SKSpriteNode) {
        let tiltLeft = SKAction.rotate(toAngle: .pi / 180 * 5, duration: 1.5, shortestUnitArc: true)
        let tiltRight = SKAction.rotate(toAngle: -.pi / 180 * 5, duration: 1.5, shortestUnitArc: true)
        let tiltSequence = SKAction.sequence([tiltLeft, tiltRight])
        let tiltLoop = SKAction.repeatForever(tiltSequence)
        node.run(tiltLoop)
    }

    private func animateCrabTilt1(node: SKSpriteNode) {
        let tiltLeft = SKAction.rotate(toAngle: .pi / 150 * 5, duration: 1, shortestUnitArc: true)
        let tiltRight = SKAction.rotate(toAngle: -.pi / 150 * 5, duration: 1, shortestUnitArc: true)
        let tiltSequence = SKAction.sequence([tiltLeft, tiltRight])
        let tiltLoop = SKAction.repeatForever(tiltSequence)
        node.run(tiltLoop)
    }

    private func animateWave() {
        let moveUp = SKAction.moveBy(x: 0, y: 20, duration: 1.0)
        let moveDown = SKAction.moveBy(x: 0, y: -20, duration: 1.0)
        let sequence = SKAction.sequence([moveUp, moveDown])
        let loop = SKAction.repeatForever(sequence)
        wave.run(loop)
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
}
