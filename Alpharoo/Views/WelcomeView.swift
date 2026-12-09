//
//  WelcomeView.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
//

import SwiftUI
import SpriteKit

struct WelcomeView: View {
    @StateObject private var router = SpriteKitRouter()

    var body: some View {
        NavigationStack {
            ZStack {
                SpriteView(scene: makeScene())
                    .ignoresSafeArea()

                // NavigationLink terikat ke router's @Published
                NavigationLink(
                    destination: ModeSelectionView(),
                    isActive: $router.shouldNavigate
                ) {
                    EmptyView()
                }
            }
        }
    }

    func makeScene() -> SKScene {
        let scene = WelcomeScene(size: CGSize(width: 1024, height: 768))
        scene.scaleMode = .aspectFill
        scene.sceneDelegate = router // ini penting!
        return scene
    }
}
