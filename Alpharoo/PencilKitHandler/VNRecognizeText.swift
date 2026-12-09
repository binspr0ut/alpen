//
//  VNRecognizeText.swift
//  Alpharoo
//
//  Created by Rigel Sundun Tandilolo on 24/06/25.
//

import Foundation
import PencilKit
import Vision

func recognizeText(canvasView: PKCanvasView, target: String, alternateTarget: String, completion: @escaping (Bool) -> Void) {
    print("📤 Starting OCR...")
    let image = getImageWithWhiteBackground(from: canvasView.drawing, canvasSize: canvasView.bounds.size)
    guard let cgImage = image.cgImage else {
        print("❌ Failed to get cgImage")
        completion(false)
        return
    }
    let request = VNRecognizeTextRequest { request, error in
        if let error = error {
            print("❌ OCR error: \(error)")
            completion(false)
            return
        }
        guard let observations = request.results as? [VNRecognizedTextObservation], !observations.isEmpty else {
            print("❌ No text observations found")
            completion(false)
            return
        }
        for observation in observations {
            if let topCandidate = observation.topCandidates(1).first {
                let text = topCandidate.string.trimmingCharacters(in: .whitespacesAndNewlines)
                print("✅ Recognized: \(text)")
                if text == target || text == alternateTarget {
                    completion(true)
                    return
                }
            }
        }
        completion(false)
    }

    request.recognitionLevel = .accurate
    request.usesLanguageCorrection = true

    let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
    DispatchQueue.global(qos: .userInitiated).async {
        do {
            try handler.perform([request])
        } catch {
            print("❌ Failed to perform OCR: \(error)")
            completion(false)
        }
    }
}

func getImageWithWhiteBackground(from drawing: PKDrawing, canvasSize: CGSize) -> UIImage {
    let format = UIGraphicsImageRendererFormat()
    format.scale = UIScreen.main.scale
    let renderer = UIGraphicsImageRenderer(size: canvasSize, format: format)

    return renderer.image { context in
        UIColor.white.setFill()
        context.fill(CGRect(origin: .zero, size: canvasSize))
        drawing.image(from: CGRect(origin: .zero, size: canvasSize), scale: UIScreen.main.scale).draw(at: .zero)
    }
}
