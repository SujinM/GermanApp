//
//  LearningStore.swift
//  GermanApp
//
//  Core App ViewModel (MVVM) coordinating SQLite database access, Spaced Repetition (SRS),
//  daily goal tracking, skill mastery diagnostics, and custom vocabulary creation.
//

import Foundation
import SwiftUI
import Combine
import UserNotifications

@MainActor
final class LearningStore: ObservableObject {

    // MARK: - SQLite Curriculum Database Reference
    let database: SQLiteCurriculumDatabase

    // MARK: - User Preferences & Onboarding
    @Published var hasCompletedOnboarding: Bool {
        didSet { saveState() }
    }
    @Published var selectedLevel: CEFRLevel {
        didSet { saveState() }
    }
    @Published var dailyGoal: DailyGoalMinutes {
        didSet { saveState() }
    }
    @Published var showAllLevelsInLists: Bool {
        didSet { saveState() }
    }

    // MARK: - Appearance & Accessibility
    @Published var appearancePreference: Int {
        didSet { saveState() }
    }
    @Published var comfortableReadingFontScale: Double {
        didSet { saveState() }
    }
    @Published var highContrastCards: Bool {
        didSet { saveState() }
    }

    // MARK: - Progress & Session Tracking
    @Published var minutesPracticedToday: Int {
        didSet { saveState() }
    }
    @Published var streakDays: Int {
        didSet { saveState() }
    }
    @Published var completedReadingIDs: Set<String> {
        didSet { saveState() }
    }
    @Published var completedListeningIDs: Set<String> {
        didSet { saveState() }
    }
    @Published var savedWordStates: [String: SRSReviewState] {
        didSet { saveState() }
    }
    @Published var quizAttempts: [QuizAttemptRecord] {
        didSet { saveState() }
    }
    @Published var downloadedOfflinePackIDs: Set<String> {
        didSet { saveState() }
    }

    // MARK: - Live Database Vocabulary & Class Notes Cache
    @Published private(set) var allDatabaseVocabulary: [VocabularyItem] = []
    @Published private(set) var classNotesByDate: [ClassNoteSession] = []

    // MARK: - Gentle Reminders
    @Published var remindersEnabled: Bool {
        didSet { saveState() }
    }
    @Published var reminderHour: Int {
        didSet { saveState() }
    }
    @Published var reminderMinute: Int {
        didSet { saveState() }
    }
    @Published var reminderStatusNote: String = "Local iPhone notifications under your control."

    // MARK: - Navigation
    @Published var activeTab: AppTab = .home

    private let storageKey = "com.sujin.GermanApp.persistedLearningState.v2"

    struct PersistedData: Codable {
        var hasCompletedOnboarding: Bool
        var selectedLevel: CEFRLevel
        var dailyGoal: DailyGoalMinutes
        var showAllLevelsInLists: Bool
        var appearancePreference: Int
        var comfortableReadingFontScale: Double
        var highContrastCards: Bool
        var minutesPracticedToday: Int
        var streakDays: Int
        var completedReadingIDs: Set<String>
        var completedListeningIDs: Set<String>
        var savedWordStates: [String: SRSReviewState]
        var quizAttempts: [QuizAttemptRecord]
        var downloadedOfflinePackIDs: Set<String>
        var remindersEnabled: Bool
        var reminderHour: Int
        var reminderMinute: Int
    }

    init(inMemoryDefaultsOnly: Bool = false) {
        self.database = inMemoryDefaultsOnly ? SQLiteCurriculumDatabase(inMemory: true) : SQLiteCurriculumDatabase.shared

        if !inMemoryDefaultsOnly,
           let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode(PersistedData.self, from: data) {
            self.hasCompletedOnboarding = decoded.hasCompletedOnboarding
            self.selectedLevel = decoded.selectedLevel
            self.dailyGoal = decoded.dailyGoal
            self.showAllLevelsInLists = decoded.showAllLevelsInLists
            self.appearancePreference = decoded.appearancePreference
            self.comfortableReadingFontScale = decoded.comfortableReadingFontScale
            self.highContrastCards = decoded.highContrastCards
            self.minutesPracticedToday = decoded.minutesPracticedToday
            self.streakDays = decoded.streakDays
            self.completedReadingIDs = decoded.completedReadingIDs
            self.completedListeningIDs = decoded.completedListeningIDs
            self.savedWordStates = decoded.savedWordStates
            self.quizAttempts = decoded.quizAttempts
            self.downloadedOfflinePackIDs = decoded.downloadedOfflinePackIDs
            self.remindersEnabled = decoded.remindersEnabled
            self.reminderHour = decoded.reminderHour
            self.reminderMinute = decoded.reminderMinute
        } else {
            self.hasCompletedOnboarding = false
            self.selectedLevel = .b1
            self.dailyGoal = .ten
            self.showAllLevelsInLists = true
            self.appearancePreference = 0
            self.comfortableReadingFontScale = 1.05
            self.highContrastCards = false
            self.minutesPracticedToday = 4
            self.streakDays = 3
            self.completedReadingIDs = []
            self.completedListeningIDs = []

            let now = Date()
            self.savedWordStates = [
                "voc-work-1": SRSReviewState(
                    wordID: "voc-work-1",
                    intervalDays: 1,
                    easeFactor: 2.5,
                    repetitionCount: 1,
                    nextReviewDate: now.addingTimeInterval(-3600),
                    lastReviewedDate: now.addingTimeInterval(-86400)
                ),
                "voc-work-2": SRSReviewState(
                    wordID: "voc-work-2",
                    intervalDays: 0,
                    easeFactor: 2.5,
                    repetitionCount: 0,
                    nextReviewDate: now.addingTimeInterval(-1800),
                    lastReviewedDate: nil
                ),
                "voc-travel-1": SRSReviewState(
                    wordID: "voc-travel-1",
                    intervalDays: 2,
                    easeFactor: 2.4,
                    repetitionCount: 1,
                    nextReviewDate: now.addingTimeInterval(-600),
                    lastReviewedDate: now.addingTimeInterval(-172800)
                ),
                "voc-rel-1": SRSReviewState(
                    wordID: "voc-rel-1",
                    intervalDays: 4,
                    easeFactor: 2.6,
                    repetitionCount: 2,
                    nextReviewDate: now.addingTimeInterval(86400 * 3),
                    lastReviewedDate: now.addingTimeInterval(-86400)
                )
            ]
            self.quizAttempts = []
            self.downloadedOfflinePackIDs = ["pack-b1-core", "pack-b2-core"]
            self.remindersEnabled = false
            self.reminderHour = 19
            self.reminderMinute = 30
        }

        reloadDatabaseVocabulary()
        reloadClassNotes()
    }

    func reloadDatabaseVocabulary() {
        allDatabaseVocabulary = database.fetchAllVocabulary()
    }

    func reloadClassNotes() {
        classNotesByDate = database.fetchAllClassNotes()
    }

    func updateClassNoteTranscript(sessionID: String, germanTranscript: String, englishTranslation: String) {
        guard var session = classNotesByDate.first(where: { $0.id == sessionID }) else { return }
        session.listeningSection.userTranscriptGerman = germanTranscript
        session.listeningSection.userTranslationEnglish = englishTranslation
        database.upsertClassNoteSession(session)
        reloadClassNotes()
    }

    func addOrUpdateClassNoteSession(_ session: ClassNoteSession) {
        database.upsertClassNoteSession(session)
        reloadClassNotes()
    }

    /// Adds a custom German word directly into the SQLite database and optionally enrolls it into Spaced Repetition.
    func addCustomVocabularyWord(_ item: VocabularyItem, addToReviewList: Bool = true) {
        database.upsertVocabularyItem(item, isUserCreated: true)
        reloadDatabaseVocabulary()
        if addToReviewList {
            savedWordStates[item.id] = SRSReviewState(
                wordID: item.id,
                intervalDays: 0,
                easeFactor: 2.5,
                repetitionCount: 0,
                nextReviewDate: Date(),
                lastReviewedDate: nil
            )
        }
    }

    func deleteCustomVocabularyWord(id: String) {
        database.deleteUserVocabularyItem(id: id)
        savedWordStates.removeValue(forKey: id)
        reloadDatabaseVocabulary()
    }

    var preferredColorScheme: ColorScheme? {
        switch appearancePreference {
        case 1: return .light
        case 2: return .dark
        default: return nil
        }
    }

    // MARK: - Filtered Content Helpers

    var visibleReadingPassages: [ReadingPassage] {
        let all = SampleContent.readingPassages
        if showAllLevelsInLists {
            return all.sorted { ($0.level == selectedLevel ? 0 : 1) < ($1.level == selectedLevel ? 0 : 1) }
        }
        return all.filter { $0.level == selectedLevel }
    }

    var visibleListeningTracks: [ListeningTrack] {
        let all = SampleContent.listeningTracks
        if showAllLevelsInLists {
            return all.sorted { ($0.level == selectedLevel ? 0 : 1) < ($1.level == selectedLevel ? 0 : 1) }
        }
        return all.filter { $0.level == selectedLevel }
    }

    var visibleQuizDecks: [QuizDeck] {
        let all = SampleContent.quizDecks
        if showAllLevelsInLists {
            return all.sorted { ($0.level == selectedLevel ? 0 : 1) < ($1.level == selectedLevel ? 0 : 1) }
        }
        return all.filter { $0.level == selectedLevel || $0.isWeeklyProgressTest }
    }

    // MARK: - Spaced Repetition (SRS) Logic

    func isWordSaved(_ wordID: String) -> Bool {
        savedWordStates[wordID] != nil
    }

    func toggleSavedWord(_ wordID: String) {
        if savedWordStates[wordID] != nil {
            savedWordStates.removeValue(forKey: wordID)
        } else {
            savedWordStates[wordID] = SRSReviewState(
                wordID: wordID,
                intervalDays: 0,
                easeFactor: 2.5,
                repetitionCount: 0,
                nextReviewDate: Date(),
                lastReviewedDate: nil
            )
        }
    }

    func saveGlossaryWordToReview(_ entry: WordGlossaryEntry) -> VocabularyItem {
        if let existing = allDatabaseVocabulary.first(where: {
            SampleContent.normalizeToken($0.germanTerm).contains(entry.normalizedKey)
        }) {
            if !isWordSaved(existing.id) {
                toggleSavedWord(existing.id)
            }
            return existing
        }

        let customID = "glossary-\(entry.normalizedKey)"
        let newItem = VocabularyItem(
            id: customID,
            germanTerm: entry.lemma,
            englishMeaning: entry.englishMeaning,
            level: selectedLevel,
            topic: .dailyLife,
            partOfSpeech: entry.article != nil ? .noun : (entry.verbForms != nil ? .verb : .phrase),
            article: entry.article,
            pluralForm: entry.pluralForm,
            infinitive: entry.verbForms != nil ? entry.lemma : nil,
            commonVerbForms: entry.verbForms,
            grammarNote: "Saved from Reading Passage",
            exampleGerman: entry.exampleGerman,
            exampleEnglish: entry.exampleEnglish,
            phoneticHint: "B1–B2 Context",
            audioFileName: nil,
            isUserCreated: true
        )
        addCustomVocabularyWord(newItem, addToReviewList: true)
        return newItem
    }

    var allSavedVocabularyItems: [VocabularyItem] {
        var result: [VocabularyItem] = []
        for (wordID, _) in savedWordStates {
            if let dbItem = allDatabaseVocabulary.first(where: { $0.id == wordID }) {
                result.append(dbItem)
            } else if let standard = SampleContent.vocabularyItems.first(where: { $0.id == wordID }) {
                result.append(standard)
            } else if wordID.hasPrefix("glossary-") {
                let key = String(wordID.dropFirst("glossary-".count))
                let entry = SampleContent.lookupWord(key)
                result.append(
                    VocabularyItem(
                        id: wordID,
                        germanTerm: entry.lemma,
                        englishMeaning: entry.englishMeaning,
                        level: selectedLevel,
                        topic: .dailyLife,
                        partOfSpeech: entry.article != nil ? .noun : (entry.verbForms != nil ? .verb : .phrase),
                        article: entry.article,
                        pluralForm: entry.pluralForm,
                        infinitive: entry.verbForms != nil ? entry.lemma : nil,
                        commonVerbForms: entry.verbForms,
                        grammarNote: "Saved from Reading",
                        exampleGerman: entry.exampleGerman,
                        exampleEnglish: entry.exampleEnglish,
                        phoneticHint: "Saved Word"
                    )
                )
            }
        }
        return result.sorted { $0.germanTerm < $1.germanTerm }
    }

    var dueReviewVocabularyItems: [VocabularyItem] {
        allSavedVocabularyItems.filter { item in
            guard let state = savedWordStates[item.id] else { return false }
            return state.isDue
        }
    }

    func recordSRSReview(for wordID: String, quality: SRSQuality) {
        var state = savedWordStates[wordID] ?? SRSReviewState(
            wordID: wordID,
            intervalDays: 0,
            easeFactor: 2.5,
            repetitionCount: 0,
            nextReviewDate: Date(),
            lastReviewedDate: nil
        )

        let now = Date()
        state.lastReviewedDate = now

        switch quality {
        case .again:
            state.repetitionCount = 0
            state.intervalDays = 0
            state.easeFactor = max(1.3, state.easeFactor - 0.2)
            state.nextReviewDate = now.addingTimeInterval(600)
        case .hard:
            state.repetitionCount += 1
            state.intervalDays = max(1, Int((Double(max(1, state.intervalDays)) * 1.2).rounded()))
            state.easeFactor = max(1.3, state.easeFactor - 0.15)
            state.nextReviewDate = Calendar.current.date(byAdding: .day, value: state.intervalDays, to: now) ?? now.addingTimeInterval(86400)
        case .good:
            state.repetitionCount += 1
            if state.repetitionCount == 1 {
                state.intervalDays = 2
            } else if state.repetitionCount == 2 {
                state.intervalDays = 4
            } else {
                state.intervalDays = max(3, Int((Double(state.intervalDays) * state.easeFactor).rounded()))
            }
            state.nextReviewDate = Calendar.current.date(byAdding: .day, value: state.intervalDays, to: now) ?? now.addingTimeInterval(86400 * 3)
        case .easy:
            state.repetitionCount += 1
            state.easeFactor = min(3.0, state.easeFactor + 0.15)
            let base = max(3, state.intervalDays)
            state.intervalDays = Int((Double(base) * state.easeFactor * 1.25).rounded())
            state.nextReviewDate = Calendar.current.date(byAdding: .day, value: state.intervalDays, to: now) ?? now.addingTimeInterval(86400 * 7)
        }

        savedWordStates[wordID] = state
        addPracticeMinutes(1)
    }

    // MARK: - Lesson & Quiz Completion

    func markReadingCompleted(_ passage: ReadingPassage) {
        let isNew = !completedReadingIDs.contains(passage.id)
        completedReadingIDs.insert(passage.id)
        if isNew {
            addPracticeMinutes(passage.estimatedMinutes)
        }
    }

    func markListeningCompleted(_ track: ListeningTrack) {
        let isNew = !completedListeningIDs.contains(track.id)
        completedListeningIDs.insert(track.id)
        if isNew {
            addPracticeMinutes(track.estimatedMinutes)
        }
    }

    func recordQuizAttempt(deck: QuizDeck, score: Int, total: Int, perSkillAccuracy: [SkillCategory: Double]) {
        let attempt = QuizAttemptRecord(
            id: UUID(),
            quizID: deck.id,
            quizTitle: deck.title,
            date: Date(),
            score: score,
            totalQuestions: total,
            skillBreakdown: perSkillAccuracy
        )
        quizAttempts.insert(attempt, at: 0)
        addPracticeMinutes(deck.estimatedMinutes)
    }

    func addPracticeMinutes(_ minutes: Int) {
        minutesPracticedToday = min(60, minutesPracticedToday + max(1, minutes))
    }

    // MARK: - Skill Progress & Diagnostic Analytics

    func masteryScore(for skill: SkillCategory) -> Double {
        switch skill {
        case .reading:
            let total = Double(max(1, SampleContent.readingPassages.count))
            let completedRatio = Double(completedReadingIDs.count) / total
            let quizAccuracy = averageQuizAccuracy(for: .reading)
            return min(1.0, 0.35 + (completedRatio * 0.45) + (quizAccuracy * 0.20))

        case .vocabulary:
            let totalSaved = Double(max(1, savedWordStates.count))
            let reviewedCount = Double(savedWordStates.values.filter { $0.repetitionCount > 0 }.count)
            let srsRatio = min(1.0, reviewedCount / totalSaved)
            let quizAccuracy = averageQuizAccuracy(for: .vocabulary)
            return min(1.0, 0.30 + (srsRatio * 0.45) + (quizAccuracy * 0.25))

        case .listening:
            let total = Double(max(1, SampleContent.listeningTracks.count))
            let completedRatio = Double(completedListeningIDs.count) / total
            let quizAccuracy = averageQuizAccuracy(for: .listening)
            return min(1.0, 0.28 + (completedRatio * 0.47) + (quizAccuracy * 0.25))

        case .grammar:
            let quizAccuracy = averageQuizAccuracy(for: .grammar)
            if quizAttempts.isEmpty {
                return 0.42
            }
            return min(1.0, max(0.25, quizAccuracy))
        }
    }

    private func averageQuizAccuracy(for skill: SkillCategory) -> Double {
        let values = quizAttempts.compactMap { $0.skillBreakdown[skill] }
        guard !values.isEmpty else { return 0.5 }
        return values.reduce(0.0, +) / Double(values.count)
    }

    var skillsNeedingPractice: [SkillCategory] {
        SkillCategory.allCases.sorted { masteryScore(for: $0) < masteryScore(for: $1) }
    }

    // MARK: - Dynamic Daily Learning Plan (Scaled to 5, 10, or 15 min goal)

    var dailyPlanTasks: [DailyPlanTask] {
        let recommendedReading = visibleReadingPassages.first ?? SampleContent.readingPassages[0]
        let recommendedListening = visibleListeningTracks.first ?? SampleContent.listeningTracks[0]
        let dueCount = dueReviewVocabularyItems.count

        var tasks: [DailyPlanTask] = [
            DailyPlanTask(
                id: "plan-vocab",
                title: dueCount > 0 ? "Review \(dueCount) due vocabulary words" : "Explore \(allDatabaseVocabulary.count) SQLite vocabulary words",
                subtitle: "Spaced repetition · articles, plurals & verb forms",
                skill: .vocabulary,
                level: selectedLevel,
                estimatedMinutes: 3,
                isCompleted: dueCount == 0 && !savedWordStates.isEmpty,
                targetTab: .vocabulary
            ),
            DailyPlanTask(
                id: "plan-reading",
                title: recommendedReading.titleGerman,
                subtitle: "\(recommendedReading.format.rawValue) · Tap words for grammar & translation",
                skill: .reading,
                level: recommendedReading.level,
                estimatedMinutes: recommendedReading.estimatedMinutes,
                isCompleted: completedReadingIDs.contains(recommendedReading.id),
                targetTab: .reading
            )
        ]

        if dailyGoal == .ten || dailyGoal == .fifteen {
            tasks.append(
                DailyPlanTask(
                    id: "plan-listening",
                    title: recommendedListening.titleGerman,
                    subtitle: "\(recommendedListening.format.rawValue) · Transcript & speed control",
                    skill: .listening,
                    level: recommendedListening.level,
                    estimatedMinutes: recommendedListening.estimatedMinutes,
                    isCompleted: completedListeningIDs.contains(recommendedListening.id),
                    targetTab: .listening
                )
            )
        }

        if dailyGoal == .fifteen {
            tasks.append(
                DailyPlanTask(
                    id: "plan-quiz",
                    title: "Quick Grammar & Recall Check",
                    subtitle: "Multiple choice, matching & sentence ordering",
                    skill: .grammar,
                    level: selectedLevel,
                    estimatedMinutes: 4,
                    isCompleted: !quizAttempts.isEmpty,
                    targetTab: .quizzes
                )
            )
        }

        return tasks
    }

    // MARK: - Gentle Local Notifications

    func updateReminderSchedule() {
        guard remindersEnabled else {
            UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["german-daily-reminder"])
            reminderStatusNote = "Reminders are paused. Turn on anytime."
            return
        }

        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, _ in
            Task { @MainActor in
                if granted {
                    let content = UNMutableNotificationContent()
                    content.title = "Zeit für Deutsch (\(self.selectedLevel.rawValue))"
                    content.body = "Your \(self.dailyGoal.rawValue)-minute German session is ready—review due words or read a short text."
                    content.sound = .default

                    var dateComponents = DateComponents()
                    dateComponents.hour = self.reminderHour
                    dateComponents.minute = self.reminderMinute

                    let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                    let request = UNNotificationRequest(identifier: "german-daily-reminder", content: content, trigger: trigger)
                    try? await UNUserNotificationCenter.current().add(request)

                    let formattedTime = String(format: "%02d:%02d", self.reminderHour, self.reminderMinute)
                    self.reminderStatusNote = "Scheduled daily at \(formattedTime) (local on-device notification)."
                } else {
                    self.reminderStatusNote = "Notification permission not granted in iOS Settings."
                }
            }
        }
    }

    // MARK: - Persistence

    private func saveState() {
        let snapshot = PersistedData(
            hasCompletedOnboarding: hasCompletedOnboarding,
            selectedLevel: selectedLevel,
            dailyGoal: dailyGoal,
            showAllLevelsInLists: showAllLevelsInLists,
            appearancePreference: appearancePreference,
            comfortableReadingFontScale: comfortableReadingFontScale,
            highContrastCards: highContrastCards,
            minutesPracticedToday: minutesPracticedToday,
            streakDays: streakDays,
            completedReadingIDs: completedReadingIDs,
            completedListeningIDs: completedListeningIDs,
            savedWordStates: savedWordStates,
            quizAttempts: quizAttempts,
            downloadedOfflinePackIDs: downloadedOfflinePackIDs,
            remindersEnabled: remindersEnabled,
            reminderHour: reminderHour,
            reminderMinute: reminderMinute
        )
        if let data = try? JSONEncoder().encode(snapshot) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }
}
