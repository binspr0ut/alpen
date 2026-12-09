//
//  SceneManager.swift
//  Alpharoo
//
//  Created by Mahardika Putra Wardhana on 24/06/25.
//

import Foundation
import SpriteKit

class SceneManager: ObservableObject {
    @Published var currentScene: SKScene
    @Published var sceneID = UUID() // digunakan untuk trigger render ulang

    let sceneOne = LevelOneSceneOne(size: UIScreen.main.bounds.size)
    let sceneTwo = LevelOneSceneTwo(size: UIScreen.main.bounds.size)

    init() {
        currentScene = sceneOne
    }

    func updateScene(for stageIndex: Int, stage: StageType) {
        if stageIndex == 0 {
            currentScene = sceneOne
        } else if stageIndex == 1 {
            currentScene = sceneTwo
        }
        sceneID = UUID() // trigger ulang view
    }
}
