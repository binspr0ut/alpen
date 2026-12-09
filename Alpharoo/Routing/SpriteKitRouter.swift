//
//  SpriteKitRouter.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 23/06/25.
//

import Foundation
import Combine

protocol LetterMapSceneDelegate: AnyObject {
    func didSelectLetter(_ char: String)
    func didTapBack()
}

// MARK: - Router Class
class SpriteKitRouter: ObservableObject, WelcomeSceneDelegate, LetterMapSceneDelegate {
    // Untuk WelcomeScene
    
    
    @Published var shouldNavigate = false
    func didTapPlay() {
        print("✅ didTapPlay triggered")
        shouldNavigate = true
    }

    // Untuk LetterMapScene
    var didSelectLetterHandler: ((String) -> Void)? = nil
    var didTapBackHandler: (() -> Void)? = nil

    init(didSelectLetter: ((String) -> Void)? = nil,
         didTapBack: (() -> Void)? = nil) {
        self.didSelectLetterHandler = didSelectLetter
        self.didTapBackHandler = didTapBack
    }

    func didSelectLetter(_ character: String) {
        print("✅ Selected Letter: \(character)")
        didSelectLetterHandler?(character)
    }

    func didTapBack() {
        print("🔙 Back tapped")
        didTapBackHandler?()
    }
}
