//
//  AlpharooWidget.swift
//  AlpharooWidget
//
//  Created by Rigel Sundun Tandilolo on 18/06/25.

import WidgetKit
import SwiftUI

// MARK: - Entry Model
struct DemoLetterEntry: TimelineEntry {
    let date: Date
    let currentLetter: String
}

// MARK: - Timeline Provider
struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> DemoLetterEntry {
        DemoLetterEntry(date: Date(), currentLetter: "B")
    }

    func getSnapshot(in context: Context, completion: @escaping (DemoLetterEntry) -> ()) {
        let entry = DemoLetterEntry(date: Date(), currentLetter: getCurrentLetter())
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<DemoLetterEntry>) -> ()) {
        let entry = DemoLetterEntry(date: Date(), currentLetter: getCurrentLetter())
        let refreshDate = Calendar.current.date(byAdding: .minute, value: 15, to: Date())!
        let timeline = Timeline(entries: [entry], policy: .after(refreshDate))
        completion(timeline)
    }

    private func getCurrentLetter() -> String {
        // Versi demo statis, bisa diganti ke App Group nanti
        return "B"
    }
}

// MARK: - Widget View
struct AlpharooWidgetEntryView: View {
    var entry: DemoLetterEntry

    var body: some View {
        GeometryReader { geo in
            ZStack {
                VStack(spacing: 10) {
                    Text("Huruf Hari Ini")
                        .font(.headline)
                        .foregroundColor(.white)
                        .shadow(radius: 1)

                    ZStack {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 72, height: 72)
                            .shadow(radius: 4)

                        Text(entry.currentLetter)
                            .font(.system(size: 42, weight: .black))
                            .foregroundColor(.blue)
                    }

                    Text("Ayo lanjut menulis!")
                        .font(.caption2)
                        .foregroundColor(.white.opacity(0.9))
                }
    //            .padding()
            }.frame(width: geo.size.width, height: geo.size.height)
                .clipped()
        }
        
    }
}

// MARK: - Widget Registration
@main
struct AlpharooWidget: Widget {
    let kind: String = "AlpharooWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { (entry: Provider.Entry) in
            AlpharooWidgetEntryView(entry: entry)
                .containerBackground(LinearGradient(
                    gradient: Gradient(colors: [Color("SkyBlue"), Color.blue]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ), for: .widget)
//                .frame(maxWidth: .infinity, maxHeight: .infinity)    // << here !!
//                       .background(Color.green)
        }
        
//        .configurationDisplayName("Huruf Hari Ini")
//        .description("Lihat huruf yang sedang kamu pelajari.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
