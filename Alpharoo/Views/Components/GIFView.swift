//
//  GIFView.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 20/06/25.
//

import SwiftUI
import WebKit

struct GIFView: UIViewRepresentable {
    let gifName: String // bisa "A", "B", "C"

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.scrollView.isScrollEnabled = false
        webView.backgroundColor = .clear
        webView.isOpaque = false

        // Gunakan nama file yang dinamis
        if let path = Bundle.main.path(forResource: gifName, ofType: "gif") {
            let data = try? Data(contentsOf: URL(fileURLWithPath: path))
            webView.load(data!,
                         mimeType: "image/gif",
                         characterEncodingName: "UTF-8",
                         baseURL: URL(fileURLWithPath: path))
        } else {
            print("⚠️ GIF '\(gifName).gif' not found in bundle.")
        }

        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
