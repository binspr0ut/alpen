//
//  ModeSelectionView.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
//

import SpriteKit
import SwiftUI

struct ModeSelectionView: View {
    @ObservedObject var progress = GameProgressManager.shared
    @StateObject private var router = ModeRouter()

    // Simpan scene agar bisa di-update
    @State private var scene = ModeSelectionScene(size: CGSize(width: 1024, height: 768))
    @State private var sceneID = UUID()

    var body: some View {
        NavigationStack {
            ZStack {
                SpriteView(scene: scene)
                    .id(sceneID) // 🔁 agar bisa di-refresh
                    .ignoresSafeArea()

                // Navigasi
                NavigationLink(destination: LetterMapView(), isActive: $router.goToLetterMode) {
                    EmptyView()
                }
                NavigationLink(destination: LevelOne(), isActive: $router.goToStoryMode) {
                    EmptyView()
                }
            }
            .onAppear {
                let newScene = ModeSelectionScene(size: CGSize(width: 1024, height: 768))

                newScene.scaleMode = .aspectFill
                newScene.sceneDelegate = router
                newScene.isStoryUnlocked = progress.letters.prefix(3).allSatisfy { $0.status == .completed }

                scene = newScene
                sceneID = UUID() // 💥 trigger SpriteView to rebuild

//                scene.updateStoryBookState() // refresh visual awal
            }
            .onChange(of: progress.letters) { _ in
                // Deteksi apakah semua huruf A–C selesai
                if progress.letters.prefix(3).allSatisfy({ $0.status == .completed }) {
                    scene.isStoryUnlocked = true
                    scene.updateStoryBookState() // update tampilan buku
                }
            }
        }
    }
}
