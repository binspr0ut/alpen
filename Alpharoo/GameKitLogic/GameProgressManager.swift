//
//  GameProgressManager.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
//


import Foundation

class GameProgressManager: ObservableObject {
    static let shared = GameProgressManager()

    @Published var letters: [Letter] = []

    private let key = "letterProgress"

    private init() {
        loadProgress()
    } 

    func loadProgress() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([Letter].self, from: data)
        {
            letters = decoded
        } else {
            // Initial state: A is unlocked, others locked
            letters = [
                Letter(character: "A", target: "Aa", alternateTarget: "AA", status: .unlocked),
                Letter(character: "B", target: "Bb", alternateTarget: "BB", status: .locked),
                Letter(character: "C", target: "Cc", alternateTarget: "CC", status: .locked)
            ]
            saveProgress()
        }
    }
    
    func unlockNextLetter(after character: String) {
        guard let currentIndex = letters.firstIndex(where: { $0.character == character }) else { return }
        let nextIndex = currentIndex + 1
        if nextIndex < letters.count {
            if letters[nextIndex].status == .locked {
                letters[nextIndex].status = .unlocked
                saveProgress()
            }
        }
    }


    func saveProgress() {
        if let data = try? JSONEncoder().encode(letters) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    func markCompleted(_ character: String) {
        if let index = letters.firstIndex(where: { $0.character == character }) {
            letters[index].status = .completed
            // Unlock next
            if index + 1 < letters.count {
                if letters[index + 1].status == .unlocked {
                    letters[index + 1].status = .unlocked
                }
            }
            saveProgress()
        }
    }

    func resetProgress() {
        UserDefaults.standard.removeObject(forKey: key)
        loadProgress()
    }
}
