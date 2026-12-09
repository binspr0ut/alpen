//
//  LetterNodeView.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
// UNTUK INDIKATOR HURUFNYA MASIH KE-LOCK ATAU UDAH BISA DIAKSES

import SwiftUI

struct LetterNodeView: View {
    let letter: Letter

    var imageName: String {
        switch letter.character {
        case "A":
            return "huruf_a" // selalu unlocked
        case "B":
            return letter.status == .locked ? "b_abu" : "huruf_b"
        case "C":
            return letter.status == .locked ? "c_abu" : "huruf_c"
        default:
            return "gray_tombol_\(letter.character)" // fallback
        }
    }

    var body: some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: 200, height: 200)
    }
}
