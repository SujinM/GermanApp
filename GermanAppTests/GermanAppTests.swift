//
//  GermanAppTests.swift
//  GermanAppTests
//
//  Unit tests verifying the MVVM + SQLite3 Database architecture, JSON seed import,
//  custom German word creation, B1–B2 reading/listening/quiz content, and Spaced Repetition.
//

import XCTest
@testable import GermanApp

@MainActor
final class GermanAppTests: XCTestCase {

    func testSQLiteDatabaseSeedsAndQueriesVocabulary() {
        let db = SQLiteCurriculumDatabase(inMemory: true)
        let total = db.totalVocabularyCount()
        XCTAssertGreaterThanOrEqual(total, 28, "SQLite database should seed all bundled B1–B2 vocabulary items")

        // Query by topic
        let workWords = db.fetchAllVocabulary(topic: .work)
        XCTAssertFalse(workWords.isEmpty, "Work topic should return seeded SQLite records")

        // Search query
        let searchHits = db.fetchAllVocabulary(searchQuery: "Vereinbarung")
        XCTAssertEqual(searchHits.first?.germanTerm, "die Vereinbarung")
    }

    func testCustomWordInsertionAndJSONExportInSQLite() {
        let store = LearningStore(inMemoryDefaultsOnly: true)
        let initialCount = store.database.totalVocabularyCount()

        let customWord = VocabularyItem(
            id: "user-test-1",
            germanTerm: "die Besprechung",
            englishMeaning: "business meeting",
            level: .b1,
            topic: .work,
            partOfSpeech: .noun,
            article: "die",
            pluralForm: "die Besprechungen",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "eine Besprechung abhalten",
            exampleGerman: "Unsere wöchentliche Besprechung findet montags um neun Uhr statt.",
            exampleEnglish: "Our weekly meeting takes place on Mondays at nine o'clock.",
            phoneticHint: "beh-SHPRE-khoong",
            audioFileName: nil,
            isUserCreated: true
        )

        store.addCustomVocabularyWord(customWord, addToReviewList: true)
        XCTAssertEqual(store.database.totalVocabularyCount(), initialCount + 1)
        XCTAssertEqual(store.database.userCreatedVocabularyCount(), 1)
        XCTAssertTrue(store.isWordSaved("user-test-1"))

        let jsonExport = store.database.exportVocabularyAsJSON()
        XCTAssertTrue(jsonExport.contains("die Besprechung"))

        store.deleteCustomVocabularyWord(id: "user-test-1")
        XCTAssertEqual(store.database.userCreatedVocabularyCount(), 0)
    }

    func testExpandedSampleContentHasB1AndB2Lessons() {
        XCTAssertGreaterThanOrEqual(SampleContent.readingPassages.count, 6, "Should include 6 reading passages")
        XCTAssertGreaterThanOrEqual(SampleContent.listeningTracks.count, 5, "Should include 5 listening tracks")
        XCTAssertGreaterThanOrEqual(SampleContent.quizDecks.count, 4, "Should include 4 quiz decks")
    }

    func testSpacedRepetitionIntervalGrowth() {
        let store = LearningStore(inMemoryDefaultsOnly: true)
        let wordID = "voc-work-1"

        store.recordSRSReview(for: wordID, quality: .good)
        let updatedState = store.savedWordStates[wordID]
        XCTAssertNotNil(updatedState)
        XCTAssertGreaterThanOrEqual(updatedState?.intervalDays ?? 0, 2)
        XCTAssertFalse(updatedState?.isDue ?? true)
    }
}
