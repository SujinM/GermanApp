//
//  GermanAppApp.swift
//  GermanApp
//
//  Main entry point for KlarDeutsch (B1–B2 German learning app for iPhone 16 Pro).
//

import SwiftUI

@main
struct GermanAppApp: App {
    @StateObject private var store = LearningStore()
    @StateObject private var speechService = SpeechService()

    var body: some Scene {
        WindowGroup {
            ContentView(store: store, speechService: speechService)
                .preferredColorScheme(store.preferredColorScheme)
        }
    }
}
