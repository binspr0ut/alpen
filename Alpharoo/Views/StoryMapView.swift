//
//  StoryMapView.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 16/06/25.
//

//
//  StoryView.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 23/06/25.
//

import SwiftUI

struct StoryMapView: View {
    var body: some View {
        ZStack {
            Color.orange
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("📘 Story Mode")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("Halaman ini akan menampilkan kata dan cerita setelah semua huruf selesai.")
                    .font(.title3)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white.opacity(0.9))
                    .padding()

                Spacer()
            }
            .padding(.top, 100)
        }
    }
}
