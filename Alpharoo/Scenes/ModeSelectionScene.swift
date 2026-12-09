//
//  ModeSelectionScene.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 24/06/25.
//

import SpriteKit

protocol ModeSelectionSceneDelegate: AnyObject {
    func didTapLetterMode()
    func didTapStoryMode()
}

class ModeSelectionScene: SKScene {
    weak var sceneDelegate: ModeSelectionSceneDelegate?
    var isStoryUnlocked = false

    private var lockNode: SKSpriteNode?

    override func didMove(to view: SKView) {
        scaleMode = .aspectFill
        backgroundColor = .white

        // MARK: - Background

        let background = SKSpriteNode(imageNamed: "backgroundMode")
        background.position = CGPoint(x: size.width / 2, y: size.height / 2)
        background.size = size
        background.zPosition = -10
        addChild(background)

        // MARK: - Awan

        let awan = SKSpriteNode(imageNamed: "awanMode")
        awan.setScale(0.40)
        awan.position = CGPoint(x: size.width / 2, y: size.height - 400)
        awan.zPosition = -2
        addChild(awan)

        let moveUp = SKAction.moveBy(x: 30, y: 20, duration: 2.6)
        let moveDown = moveUp.reversed()
        awan.run(.repeatForever(.sequence([moveUp, moveDown])))

        // MARK: - Judul

        let title = SKSpriteNode(imageNamed: "titleMode")
        title.setScale(0.3)
        title.position = CGPoint(x: size.width / 2, y: size.height - 140)
        title.zPosition = 1
        addChild(title)

        // MARK: - Buku Belajar Huruf

        let bukuABC = SKSpriteNode(imageNamed: "buku_abc")
        bukuABC.name = "letter_mode"
        bukuABC.position = CGPoint(x: size.width / 2 - 220, y: size.height / 2)
        bukuABC.setScale(0.35)
        bukuABC.zPosition = 1
        addChild(bukuABC)

        // MARK: - Buku Menulis Kata

        let bukuStoryImage = isStoryUnlocked ? "buku_fish_unlocked" : "buku_fish_locked"
        let bukuStory = SKSpriteNode(imageNamed: bukuStoryImage)
        bukuStory.name = "story_book" // <- selalu pakai nama ini agar bisa diakses kemudian
        bukuStory.position = CGPoint(x: size.width / 2 + 220, y: size.height / 2)
        bukuStory.setScale(0.35)
        bukuStory.zPosition = 1
        addChild(bukuStory)

        // MARK: - Animasi Naik-Turun (Floating)

        let floatUp = SKAction.moveBy(x: 0, y: 15, duration: 1.2)
        let floatDown = floatUp.reversed()
        let floatSequence = SKAction.sequence([floatUp, floatDown])
        let floatForever = SKAction.repeatForever(floatSequence)

        bukuABC.run(floatForever)
        bukuStory.run(floatForever)

        // MARK: - Gembok (hanya jika terkunci)

        if !isStoryUnlocked {
            let lock = SKSpriteNode(imageNamed: "lock")
            lock.name = "lock_icon"
            lock.position = CGPoint(x: bukuStory.position.x, y: bukuStory.position.y + 13)
            lock.zPosition = 2
            lock.setScale(0.25)
            addChild(lock)
            lock.run(floatForever)

            // ✅ Simpan referensi untuk shake
            lockNode = lock
        }

        updateStoryBookState()
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let nodesAtPoint = nodes(at: location)

        for node in nodesAtPoint {
            switch node.name {
            case "letter_mode":
                sceneDelegate?.didTapLetterMode()
            case "story_mode":
                sceneDelegate?.didTapStoryMode()
            case "locked":
                playShakeAnimation()
            default:
                break
            }
        }
    }

    private func playShakeAnimation() {
        guard let lock = lockNode else { return }

        let left = SKAction.rotate(byAngle: .pi / 32, duration: 0.05)
        let right = left.reversed()
        let shake = SKAction.sequence([left, right, left, right, SKAction.rotate(toAngle: 0, duration: 0.05)])
        lock.run(shake)
    }

    func updateStoryBookState() {
        if let bukuStory = childNode(withName: "story_book") as? SKSpriteNode {
            if isStoryUnlocked {
                bukuStory.texture = SKTexture(imageNamed: "buku_fish_unlocked")
                bukuStory.name = "story_mode"
            } else {
                bukuStory.texture = SKTexture(imageNamed: "buku_fish_locked")
                bukuStory.name = "locked"
            }
        }

        // 🧹 Hapus lock jika tidak diperlukan
        if isStoryUnlocked {
            childNode(withName: "lock_icon")?.removeFromParent()
        } else if childNode(withName: "lock_icon") == nil {
            let lock = SKSpriteNode(imageNamed: "lock")
            lock.name = "lock_icon"
            if let bukuStory = childNode(withName: "story_book") {
                lock.position = CGPoint(x: bukuStory.position.x, y: bukuStory.position.y + 13)
            }
            lock.zPosition = 2
            lock.setScale(0.25)
            addChild(lock)
        }
    }
}
