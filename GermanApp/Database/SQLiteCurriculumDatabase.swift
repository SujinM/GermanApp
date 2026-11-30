//
//  SQLiteCurriculumDatabase.swift
//  GermanApp
//
//  Native SQLite3 relational database engine (`SQLite3` C API built into iOS)
//  paired with JSON seed import/export.
//  Why SQLite + JSON Seed is the best architecture for a German-learning app:
//  1. Fast full-text and indexed queries across 10,000+ German words by topic, CEFR level, or prefix.
//  2. Relational storage for Spaced Repetition (SRS) scheduling, custom user-added vocabulary, and quiz history.
//  3. Zero-config JSON seed migration so you can drop new vocabulary or audio metadata into `german_curriculum_seed.json`
//     or import JSON packs at runtime without losing user progress.
//

import Foundation
import SQLite3

private let SQLITE_TRANSIENT = unsafeBitCast(-1, to: sqlite3_destructor_type.self)

@MainActor
final class SQLiteCurriculumDatabase {
    static let shared = SQLiteCurriculumDatabase()

    private var db: OpaquePointer?
    let databasePath: String

    init(inMemory: Bool = false) {
        if inMemory {
            self.databasePath = ":memory:"
        } else {
            let urls = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)
            let appSupportDir = urls[0].appendingPathComponent("KlarDeutschDB", isDirectory: true)
            try? FileManager.default.createDirectory(at: appSupportDir, withIntermediateDirectories: true)
            self.databasePath = appSupportDir.appendingPathComponent("klardeutsch_b1_b2.sqlite3").path
        }

        openDatabase()
        createTables()
        seedBundledVocabularyIfNeeded()
        seedBundledClassNotesIfNeeded()
    }

    private func openDatabase() {
        if sqlite3_open(databasePath, &db) != SQLITE_OK {
            print("Failed to open SQLite database at \(databasePath)")
        }
    }

    private func createTables() {
        let createVocabTableSQL = """
        CREATE TABLE IF NOT EXISTS vocabulary_items (
            id TEXT PRIMARY KEY,
            german_term TEXT NOT NULL,
            english_meaning TEXT NOT NULL,
            cefr_level TEXT NOT NULL,
            topic TEXT NOT NULL,
            part_of_speech TEXT NOT NULL,
            article TEXT,
            plural_form TEXT,
            infinitive TEXT,
            common_verb_forms TEXT,
            grammar_note TEXT,
            example_german TEXT NOT NULL,
            example_english TEXT NOT NULL,
            phonetic_hint TEXT NOT NULL,
            audio_file_name TEXT,
            is_user_created INTEGER NOT NULL DEFAULT 0
        );
        CREATE INDEX IF NOT EXISTS idx_vocab_topic ON vocabulary_items(topic);
        CREATE INDEX IF NOT EXISTS idx_vocab_level ON vocabulary_items(cefr_level);
        """

        let createSRSTableSQL = """
        CREATE TABLE IF NOT EXISTS srs_review_states (
            word_id TEXT PRIMARY KEY,
            interval_days INTEGER NOT NULL,
            ease_factor REAL NOT NULL,
            repetition_count INTEGER NOT NULL,
            next_review_timestamp REAL NOT NULL,
            last_reviewed_timestamp REAL
        );
        """

        let createClassNotesTableSQL = """
        CREATE TABLE IF NOT EXISTS class_note_sessions (
            id TEXT PRIMARY KEY,
            date_iso TEXT NOT NULL,
            payload_json TEXT NOT NULL
        );
        CREATE INDEX IF NOT EXISTS idx_classnotes_date ON class_note_sessions(date_iso DESC);
        """

        executeRawSQL(createVocabTableSQL)
        executeRawSQL(createSRSTableSQL)
        executeRawSQL(createClassNotesTableSQL)
    }

    private func executeRawSQL(_ sql: String) {
        var errMsg: UnsafeMutablePointer<CChar>? = nil
        if sqlite3_exec(db, sql, nil, nil, &errMsg) != SQLITE_OK {
            if let errMsg = errMsg {
                print("SQLite error: \(String(cString: errMsg))")
                sqlite3_free(errMsg)
            }
        }
    }

    // MARK: - Seed Bundled Curriculum (From SampleContent + Bundled JSON)

    func seedBundledVocabularyIfNeeded() {
        // Upsert all items from SampleContent.vocabularyItems
        for item in SampleContent.vocabularyItems {
            upsertVocabularyItem(item, isUserCreated: false)
        }

        // Also check if a bundled JSON file `german_curriculum_seed.json` exists in main bundle
        if let jsonURL = Bundle.main.url(forResource: "german_curriculum_seed", withExtension: "json"),
           let jsonData = try? Data(contentsOf: jsonURL),
           let extraItems = try? JSONDecoder().decode([VocabularyItem].self, from: jsonData) {
            for item in extraItems {
                upsertVocabularyItem(item, isUserCreated: false)
            }
        }
    }

    // MARK: - CRUD Operations for Vocabulary

    func upsertVocabularyItem(_ item: VocabularyItem, isUserCreated: Bool = false) {
        let sql = """
        INSERT INTO vocabulary_items (
            id, german_term, english_meaning, cefr_level, topic, part_of_speech,
            article, plural_form, infinitive, common_verb_forms, grammar_note,
            example_german, example_english, phonetic_hint, audio_file_name, is_user_created
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ON CONFLICT(id) DO UPDATE SET
            german_term = excluded.german_term,
            english_meaning = excluded.english_meaning,
            cefr_level = excluded.cefr_level,
            topic = excluded.topic,
            part_of_speech = excluded.part_of_speech,
            article = excluded.article,
            plural_form = excluded.plural_form,
            infinitive = excluded.infinitive,
            common_verb_forms = excluded.common_verb_forms,
            grammar_note = excluded.grammar_note,
            example_german = excluded.example_german,
            example_english = excluded.example_english,
            phonetic_hint = excluded.phonetic_hint,
            audio_file_name = excluded.audio_file_name;
        """

        var stmt: OpaquePointer? = nil
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return }
        defer { sqlite3_finalize(stmt) }

        bindText(stmt, index: 1, value: item.id)
        bindText(stmt, index: 2, value: item.germanTerm)
        bindText(stmt, index: 3, value: item.englishMeaning)
        bindText(stmt, index: 4, value: item.level.rawValue)
        bindText(stmt, index: 5, value: item.topic.rawValue)
        bindText(stmt, index: 6, value: item.partOfSpeech.rawValue)
        bindOptionalText(stmt, index: 7, value: item.article)
        bindOptionalText(stmt, index: 8, value: item.pluralForm)
        bindOptionalText(stmt, index: 9, value: item.infinitive)
        bindOptionalText(stmt, index: 10, value: item.commonVerbForms)
        bindOptionalText(stmt, index: 11, value: item.grammarNote)
        bindText(stmt, index: 12, value: item.exampleGerman)
        bindText(stmt, index: 13, value: item.exampleEnglish)
        bindText(stmt, index: 14, value: item.phoneticHint)
        bindOptionalText(stmt, index: 15, value: item.audioFileName)
        sqlite3_bind_int(stmt, 16, isUserCreated ? 1 : 0)

        sqlite3_step(stmt)
    }

    func fetchAllVocabulary(
        topic: VocabularyTopic? = nil,
        level: CEFRLevel? = nil,
        searchQuery: String = ""
    ) -> [VocabularyItem] {
        var sql = """
        SELECT id, german_term, english_meaning, cefr_level, topic, part_of_speech,
               article, plural_form, infinitive, common_verb_forms, grammar_note,
               example_german, example_english, phonetic_hint, audio_file_name, is_user_created
        FROM vocabulary_items
        WHERE 1=1
        """
        var bindArgs: [String] = []

        if let topic = topic {
            sql += " AND topic = ?"
            bindArgs.append(topic.rawValue)
        }
        if let level = level {
            sql += " AND cefr_level = ?"
            bindArgs.append(level.rawValue)
        }
        let trimmedSearch = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        if !trimmedSearch.isEmpty {
            sql += " AND (german_term LIKE ? OR english_meaning LIKE ? OR example_german LIKE ?)"
            let pattern = "%\(trimmedSearch)%"
            bindArgs.append(contentsOf: [pattern, pattern, pattern])
        }

        sql += " ORDER BY is_user_created DESC, topic ASC, german_term ASC;"

        var stmt: OpaquePointer? = nil
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return [] }
        defer { sqlite3_finalize(stmt) }

        for (idx, arg) in bindArgs.enumerated() {
            bindText(stmt, index: Int32(idx + 1), value: arg)
        }

        var results: [VocabularyItem] = []
        while sqlite3_step(stmt) == SQLITE_ROW {
            let id = columnText(stmt, index: 0)
            let germanTerm = columnText(stmt, index: 1)
            let englishMeaning = columnText(stmt, index: 2)
            let levelRaw = columnText(stmt, index: 3)
            let topicRaw = columnText(stmt, index: 4)
            let posRaw = columnText(stmt, index: 5)
            let article = columnOptionalText(stmt, index: 6)
            let pluralForm = columnOptionalText(stmt, index: 7)
            let infinitive = columnOptionalText(stmt, index: 8)
            let commonVerbForms = columnOptionalText(stmt, index: 9)
            let grammarNote = columnOptionalText(stmt, index: 10)
            let exampleGerman = columnText(stmt, index: 11)
            let exampleEnglish = columnText(stmt, index: 12)
            let phoneticHint = columnText(stmt, index: 13)
            let audioFileName = columnOptionalText(stmt, index: 14)
            let isUserCreated = sqlite3_column_int(stmt, 15) == 1

            let item = VocabularyItem(
                id: id,
                germanTerm: germanTerm,
                englishMeaning: englishMeaning,
                level: CEFRLevel(rawValue: levelRaw) ?? .b1,
                topic: VocabularyTopic(rawValue: topicRaw) ?? .dailyLife,
                partOfSpeech: PartOfSpeechType(rawValue: posRaw) ?? .noun,
                article: article,
                pluralForm: pluralForm,
                infinitive: infinitive,
                commonVerbForms: commonVerbForms,
                grammarNote: grammarNote,
                exampleGerman: exampleGerman,
                exampleEnglish: exampleEnglish,
                phoneticHint: phoneticHint,
                audioFileName: audioFileName,
                isUserCreated: isUserCreated
            )
            results.append(item)
        }

        return results
    }

    func totalVocabularyCount() -> Int {
        let sql = "SELECT COUNT(*) FROM vocabulary_items;"
        var stmt: OpaquePointer? = nil
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return 0 }
        defer { sqlite3_finalize(stmt) }
        if sqlite3_step(stmt) == SQLITE_ROW {
            return Int(sqlite3_column_int(stmt, 0))
        }
        return 0
    }

    func userCreatedVocabularyCount() -> Int {
        let sql = "SELECT COUNT(*) FROM vocabulary_items WHERE is_user_created = 1;"
        var stmt: OpaquePointer? = nil
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return 0 }
        defer { sqlite3_finalize(stmt) }
        if sqlite3_step(stmt) == SQLITE_ROW {
            return Int(sqlite3_column_int(stmt, 0))
        }
        return 0
    }

    func deleteUserVocabularyItem(id: String) {
        let sql = "DELETE FROM vocabulary_items WHERE id = ? AND is_user_created = 1;"
        var stmt: OpaquePointer? = nil
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return }
        defer { sqlite3_finalize(stmt) }
        bindText(stmt, index: 1, value: id)
        sqlite3_step(stmt)
    }

    /// Exports all vocabulary items as pretty-printed JSON so the learner or developer can back up or extend the curriculum.
    func exportVocabularyAsJSON() -> String {
        let all = fetchAllVocabulary()
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        guard let data = try? encoder.encode(all),
              let str = String(data: data, encoding: .utf8) else {
            return "[]"
        }
        return str
    }

    /// Imports an array of VocabularyItems from a JSON string into SQLite.
    @discardableResult
    func importVocabularyFromJSON(_ jsonString: String) -> Int {
        guard let data = jsonString.data(using: .utf8),
              let decoded = try? JSONDecoder().decode([VocabularyItem].self, from: data) else {
            return 0
        }
        for item in decoded {
            upsertVocabularyItem(item, isUserCreated: true)
        }
        return decoded.count
    }

    // MARK: - Class Notes CRUD (Ordered by Date Descending)

    func seedBundledClassNotesIfNeeded() {
        // Remove the removed 27 Nov 2026 class note from any existing local SQLite database
        executeRawSQL("DELETE FROM class_note_sessions WHERE id = 'classnote-2026-11-27';")

        let existing = fetchAllClassNotes()
        let existingByID = Dictionary(uniqueKeysWithValues: existing.map { ($0.id, $0) })
        for var session in SampleContent.classNoteSessions {
            if let old = existingByID[session.id] {
                if !old.listeningSection.userTranscriptGerman.isEmpty {
                    session.listeningSection.userTranscriptGerman = old.listeningSection.userTranscriptGerman
                }
                if !old.listeningSection.userTranslationEnglish.isEmpty {
                    session.listeningSection.userTranslationEnglish = old.listeningSection.userTranslationEnglish
                }
            }
            upsertClassNoteSession(session)
        }
    }

    func upsertClassNoteSession(_ session: ClassNoteSession) {
        guard let encoded = try? JSONEncoder().encode(session),
              let jsonString = String(data: encoded, encoding: .utf8) else { return }

        let sql = """
        INSERT INTO class_note_sessions (id, date_iso, payload_json)
        VALUES (?, ?, ?)
        ON CONFLICT(id) DO UPDATE SET
            date_iso = excluded.date_iso,
            payload_json = excluded.payload_json;
        """

        var stmt: OpaquePointer? = nil
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return }
        defer { sqlite3_finalize(stmt) }

        bindText(stmt, index: 1, value: session.id)
        bindText(stmt, index: 2, value: session.dateISO)
        bindText(stmt, index: 3, value: jsonString)
        sqlite3_step(stmt)
    }

    func fetchAllClassNotes() -> [ClassNoteSession] {
        let sql = "SELECT payload_json FROM class_note_sessions ORDER BY date_iso DESC;"
        var stmt: OpaquePointer? = nil
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return [] }
        defer { sqlite3_finalize(stmt) }

        var sessions: [ClassNoteSession] = []
        while sqlite3_step(stmt) == SQLITE_ROW {
            let jsonStr = columnText(stmt, index: 0)
            if let data = jsonStr.data(using: .utf8),
               let decoded = try? JSONDecoder().decode(ClassNoteSession.self, from: data) {
                sessions.append(decoded)
            }
        }
        return sessions
    }

    // MARK: - SQLite Parameter Binding Helpers

    private func bindText(_ stmt: OpaquePointer?, index: Int32, value: String) {
        sqlite3_bind_text(stmt, index, (value as NSString).utf8String, -1, SQLITE_TRANSIENT)
    }

    private func bindOptionalText(_ stmt: OpaquePointer?, index: Int32, value: String?) {
        if let value = value, !value.isEmpty {
            bindText(stmt, index: index, value: value)
        } else {
            sqlite3_bind_null(stmt, index)
        }
    }

    private func columnText(_ stmt: OpaquePointer?, index: Int32) -> String {
        guard let cStr = sqlite3_column_text(stmt, index) else { return "" }
        return String(cString: cStr)
    }

    private func columnOptionalText(_ stmt: OpaquePointer?, index: Int32) -> String? {
        guard sqlite3_column_type(stmt, index) != SQLITE_NULL,
              let cStr = sqlite3_column_text(stmt, index) else {
            return nil
        }
        return String(cString: cStr)
    }
}
