//
//  WelcomeScene.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 23/06/25.
//

import SpriteKit

protocol WelcomeSceneDelegate: AnyObject {
    func didTapPlay()
}

class WelcomeScene: SKScene {
    weak var sceneDelegate: WelcomeSceneDelegate?

    override func didMove(to view: SKView) {
        scaleMode = .aspectFill
        backgroundColor = .white

        // MARK: - Background
        let background = SKSpriteNode(imageNamed: "backgroundHome")
        background.position = CGPoint(x: size.width / 2, y: size.height / 2)
        background.size = size
        background.zPosition = -10
        addChild(background)

        // MARK: - Awan
        let awan = SKSpriteNode(imageNamed: "awanHome")
        awan.setScale(0.40)
        awan.position = CGPoint(x: size.width / 2, y: size.height - 200)
        awan.zPosition = -2
        addChild(awan)

        let moveUp = SKAction.moveBy(x: 0, y: 30, duration: 2.0)
        let moveDown = moveUp.reversed()
        awan.run(.repeatForever(.sequence([moveUp, moveDown])))

        // MARK: - Kincir Angin (berputar)
        let kincir = SKSpriteNode(imageNamed: "kincir_angin")
        kincir.setScale(0.5)
        kincir.position = CGPoint(x: size.width - 150, y: 506)
        kincir.zPosition = -1
        addChild(kincir)

        let rotate = SKAction.rotate(byAngle: -.pi * 2, duration: 6)
        kincir.run(.repeatForever(rotate))

        // MARK: - Logo Alpen
        let logo = SKSpriteNode(imageNamed: "logo_alpen")
        logo.setScale(0.40)
        logo.position = CGPoint(x: size.width / 2, y: size.height / 2 + 50)
        logo.zPosition = 1
        addChild(logo)

        // MARK: - Tombol Play
        let playButton = SKSpriteNode(imageNamed: "button_play")
        playButton.name = "play_button"
        playButton.setScale(0.4)
        playButton.position = CGPoint(x: size.width / 2, y: size.height / 2 - 200)
        playButton.zPosition = 1
        addChild(playButton)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let location = touches.first?.location(in: self),
              let node = nodes(at: location).first(where: { $0.name == "play_button" }) as? SKSpriteNode else {
            return
        }

        // Efek bounce (besar → kecil → normal)
        let scaleUp = SKAction.scale(to: 0.45, duration: 0.1)
        let scaleDown = SKAction.scale(to: 0.35, duration: 0.1)
        let normalScale = SKAction.scale(to: 0.4, duration: 0.1)
        let wait = SKAction.wait(forDuration: 0.1)

        let bounceSequence = SKAction.sequence([
            scaleUp,
            scaleDown,
            normalScale,
            wait,
            SKAction.run { [weak self] in
                self?.sceneDelegate?.didTapPlay()
            }
        ])

        node.run(bounceSequence)
    }
}
