//
//  ModeRouter.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 24/06/25.
//

import Foundation

class ModeRouter: ObservableObject, ModeSelectionSceneDelegate {
    @Published var goToLetterMode = false
    @Published var goToStoryMode = false

    func didTapLetterMode() {
        goToLetterMode = true
    }

    func didTapStoryMode() {
        goToStoryMode = true
    }
}
