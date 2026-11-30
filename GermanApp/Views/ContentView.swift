//
//  ContentView.swift
//  GermanApp
//
//  Root iPhone 16 Pro navigation container switching cleanly between
//  the welcoming onboarding flow and the 5-tab learning experience.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService

    init(store: LearningStore, speechService: SpeechService) {
        self.store = store
        self.speechService = speechService
    }

    var body: some View {
        Group {
            if !store.hasCompletedOnboarding {
                OnboardingView(store: store)
            } else {
                TabView(selection: $store.activeTab) {
                    HomeDashboardView(store: store)
                        .tabItem {
                            Label(AppTab.home.rawValue, systemImage: AppTab.home.icon)
                        }
                        .tag(AppTab.home)

                    ClassNotesHubView(store: store, speechService: speechService)
                        .tabItem {
                            Label(AppTab.classNotes.rawValue, systemImage: AppTab.classNotes.icon)
                        }
                        .tag(AppTab.classNotes)

                    ReadingHubView(store: store, speechService: speechService)
                        .tabItem {
                            Label(AppTab.reading.rawValue, systemImage: AppTab.reading.icon)
                        }
                        .tag(AppTab.reading)

                    VocabularyHubView(store: store, speechService: speechService)
                        .tabItem {
                            Label(AppTab.vocabulary.rawValue, systemImage: AppTab.vocabulary.icon)
                        }
                        .tag(AppTab.vocabulary)
                        .badge(store.dueReviewVocabularyItems.count)

                    ListeningHubView(store: store, speechService: speechService)
                        .tabItem {
                            Label(AppTab.listening.rawValue, systemImage: AppTab.listening.icon)
                        }
                        .tag(AppTab.listening)

                    QuizHubView(store: store, speechService: speechService)
                        .tabItem {
                            Label(AppTab.quizzes.rawValue, systemImage: AppTab.quizzes.icon)
                        }
                        .tag(AppTab.quizzes)
                }
                .tint(Color(red: 0.16, green: 0.52, blue: 0.48))
            }
        }
    }
}

#Preview {
    ContentView(
        store: LearningStore(inMemoryDefaultsOnly: true),
        speechService: SpeechService()
    )
}
