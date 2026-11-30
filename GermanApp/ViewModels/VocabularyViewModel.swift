//
//  VocabularyViewModel.swift
//  GermanApp
//
//  Dedicated MVVM ViewModel for Vocabulary browsing, SQLite search & filtering,
//  custom German word creation, JSON curriculum import/export, and Spaced Repetition (SRS).
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class VocabularyViewModel: ObservableObject {
    @Published var selectedTopic: VocabularyTopic = .work
    @Published var selectedLevelFilter: CEFRLevel? = nil
    @Published var searchQuery: String = ""
    @Published var showingCustomWordSheet: Bool = false
    @Published var showingDatabaseInspectorSheet: Bool = false

    // Custom Word Form Draft State
    @Published var draftGermanTerm: String = ""
    @Published var draftEnglishMeaning: String = ""
    @Published var draftLevel: CEFRLevel = .b1
    @Published var draftTopic: VocabularyTopic = .work
    @Published var draftPartOfSpeech: PartOfSpeechType = .noun
    @Published var draftArticle: String = "die"
    @Published var draftPluralForm: String = ""
    @Published var draftInfinitive: String = ""
    @Published var draftCommonVerbForms: String = ""
    @Published var draftGrammarNote: String = ""
    @Published var draftExampleGerman: String = ""
    @Published var draftExampleEnglish: String = ""
    @Published var draftPhoneticHint: String = ""
    @Published var draftAudioFileName: String = ""
    @Published var draftAddToSRS: Bool = true

    func filteredItems(from store: LearningStore) -> [VocabularyItem] {
        store.database.fetchAllVocabulary(
            topic: searchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? selectedTopic : nil,
            level: selectedLevelFilter,
            searchQuery: searchQuery
        )
    }

    func countForTopic(_ topic: VocabularyTopic, in store: LearningStore) -> Int {
        store.allDatabaseVocabulary.filter { $0.topic == topic }.count
    }

    var canSaveDraftWord: Bool {
        !draftGermanTerm.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !draftEnglishMeaning.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !draftExampleGerman.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func saveCustomWord(into store: LearningStore) {
        guard canSaveDraftWord else { return }

        let cleanedTerm = draftGermanTerm.trimmingCharacters(in: .whitespacesAndNewlines)
        let newItem = VocabularyItem(
            id: "user-\(UUID().uuidString.prefix(8))",
            germanTerm: cleanedTerm,
            englishMeaning: draftEnglishMeaning.trimmingCharacters(in: .whitespacesAndNewlines),
            level: draftLevel,
            topic: draftTopic,
            partOfSpeech: draftPartOfSpeech,
            article: draftPartOfSpeech == .noun ? draftArticle : nil,
            pluralForm: draftPartOfSpeech == .noun ? (draftPluralForm.isEmpty ? "—" : draftPluralForm) : nil,
            infinitive: draftPartOfSpeech == .verb ? (draftInfinitive.isEmpty ? cleanedTerm : draftInfinitive) : nil,
            commonVerbForms: draftPartOfSpeech == .verb ? (draftCommonVerbForms.isEmpty ? nil : draftCommonVerbForms) : nil,
            grammarNote: draftGrammarNote.isEmpty ? "Custom word stored in SQLite database" : draftGrammarNote,
            exampleGerman: draftExampleGerman.trimmingCharacters(in: .whitespacesAndNewlines),
            exampleEnglish: draftExampleEnglish.isEmpty ? "Custom example sentence" : draftExampleEnglish.trimmingCharacters(in: .whitespacesAndNewlines),
            phoneticHint: draftPhoneticHint.isEmpty ? "de-DE On-Device TTS" : draftPhoneticHint,
            audioFileName: draftAudioFileName.isEmpty ? nil : draftAudioFileName.trimmingCharacters(in: .whitespacesAndNewlines),
            isUserCreated: true
        )

        store.addCustomVocabularyWord(newItem, addToReviewList: draftAddToSRS)
        selectedTopic = draftTopic
        resetDraft()
        showingCustomWordSheet = false
    }

    func resetDraft() {
        draftGermanTerm = ""
        draftEnglishMeaning = ""
        draftPluralForm = ""
        draftInfinitive = ""
        draftCommonVerbForms = ""
        draftGrammarNote = ""
        draftExampleGerman = ""
        draftExampleEnglish = ""
        draftPhoneticHint = ""
        draftAudioFileName = ""
        draftAddToSRS = true
    }
}
