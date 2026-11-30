//
//  Models.swift
//  GermanApp
//
//  Core domain models for B1–B2 German learning on iPhone 16 Pro (MVVM Architecture).
//

import Foundation
import SwiftUI

// MARK: - CEFR Level & Daily Goal

enum CEFRLevel: String, Codable, CaseIterable, Identifiable {
    case b1 = "B1"
    case b2 = "B2"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .b1: return "B1 · Intermediate"
        case .b2: return "B2 · Upper-Intermediate"
        }
    }

    var shortDescription: String {
        switch self {
        case .b1:
            return "Understand everyday conversations, work discussions, and clear news articles."
        case .b2:
            return "Engage with nuanced articles, workplace negotiations, idioms, and complex grammar."
        }
    }

    var badgeColor: Color {
        switch self {
        case .b1: return Color(red: 0.16, green: 0.52, blue: 0.48)
        case .b2: return Color(red: 0.25, green: 0.38, blue: 0.68)
        }
    }
}

enum DailyGoalMinutes: Int, Codable, CaseIterable, Identifiable {
    case five = 5
    case ten = 10
    case fifteen = 15

    var id: Int { rawValue }

    var label: String {
        "\(rawValue) min / day"
    }

    var subtitle: String {
        switch self {
        case .five: return "Quick habit · 1 short text or vocabulary set daily"
        case .ten: return "Balanced pace · 2 focused modules per day"
        case .fifteen: return "Deep progress · Reading, listening, and review daily"
        }
    }
}

enum SkillCategory: String, Codable, CaseIterable, Identifiable {
    case reading = "Reading"
    case vocabulary = "Vocabulary"
    case listening = "Listening"
    case grammar = "Grammar"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .reading: return "book.pages.fill"
        case .vocabulary: return "character.book.closed.fill"
        case .listening: return "headphones"
        case .grammar: return "text.badge.checkmark"
        }
    }

    var tintColor: Color {
        switch self {
        case .reading: return Color(red: 0.16, green: 0.52, blue: 0.48)
        case .vocabulary: return Color(red: 0.82, green: 0.45, blue: 0.18)
        case .listening: return Color(red: 0.27, green: 0.43, blue: 0.72)
        case .grammar: return Color(red: 0.55, green: 0.33, blue: 0.68)
        }
    }
}

enum ContentSourceStatus: String, Codable {
    case bundledOffline = "Offline Sample"
    case downloadableOffline = "Downloadable Pack"
    case externalServiceRequired = "External Service"
}

// MARK: - 1. Reading Models

enum ReadingFormat: String, Codable {
    case article = "Article"
    case dialogue = "Dialogue"
    case story = "Everyday Story"
}

struct WordGlossaryEntry: Identifiable, Codable, Hashable {
    var id: String { normalizedKey }
    let normalizedKey: String
    let surfaceWord: String
    let lemma: String
    let partOfSpeech: String
    let englishMeaning: String
    let article: String?
    let pluralForm: String?
    let verbForms: String?
    let exampleGerman: String
    let exampleEnglish: String
}

struct ReadingParagraph: Identifiable, Codable, Hashable {
    let id: String
    let speaker: String?
    let germanText: String
    let englishTranslation: String
}

struct ReadingComprehensionQuestion: Identifiable, Codable, Hashable {
    let id: String
    let prompt: String
    let options: [String]
    let correctIndex: Int
    let explanation: String
}

struct ReadingPassage: Identifiable, Codable, Hashable {
    let id: String
    let titleGerman: String
    let titleEnglish: String
    let level: CEFRLevel
    let format: ReadingFormat
    let topic: String
    let estimatedMinutes: Int
    let summaryEnglish: String
    let paragraphs: [ReadingParagraph]
    let glossary: [String: WordGlossaryEntry]
    let questions: [ReadingComprehensionQuestion]
    let sourceStatus: ContentSourceStatus
}

// MARK: - 2. Vocabulary & Spaced Repetition Models

enum VocabularyTopic: String, Codable, CaseIterable, Identifiable {
    case work = "Work & Career"
    case travel = "Travel & Mobility"
    case health = "Health & Well-Being"
    case relationships = "Relationships & Social"
    case dailyLife = "Daily Life & Housing"

    var id: String { rawValue }

    var germanSubtitle: String {
        switch self {
        case .work: return "Beruf & Arbeitswelt"
        case .travel: return "Reisen & Unterwegs"
        case .health: return "Gesundheit & Wohlbefinden"
        case .relationships: return "Beziehungen & Gesellschaft"
        case .dailyLife: return "Alltag & Wohnen"
        }
    }

    var iconName: String {
        switch self {
        case .work: return "briefcase.fill"
        case .travel: return "tram.fill"
        case .health: return "heart.text.square.fill"
        case .relationships: return "person.2.fill"
        case .dailyLife: return "house.fill"
        }
    }
}

enum PartOfSpeechType: String, Codable, CaseIterable, Identifiable {
    case noun = "Noun"
    case verb = "Verb"
    case adjective = "Adjective / Adverb"
    case phrase = "Phrase & Expression"

    var id: String { rawValue }
}

struct VocabularyItem: Identifiable, Codable, Hashable {
    let id: String
    let germanTerm: String
    let englishMeaning: String
    let level: CEFRLevel
    let topic: VocabularyTopic
    let partOfSpeech: PartOfSpeechType
    // For nouns:
    let article: String?
    let pluralForm: String?
    // For verbs:
    let infinitive: String?
    let commonVerbForms: String?
    let grammarNote: String?
    let exampleGerman: String
    let exampleEnglish: String
    let phoneticHint: String
    // Optional bundled audio file (.m4a / .mp3) in app bundle or Documents/Audio; falls back to on-device AVSpeechSynthesizer
    var audioFileName: String? = nil
    var isUserCreated: Bool = false
}

enum SRSQuality: Int, CaseIterable {
    case again = 1
    case hard = 2
    case good = 3
    case easy = 4

    var title: String {
        switch self {
        case .again: return "Again"
        case .hard: return "Hard"
        case .good: return "Good"
        case .easy: return "Easy"
        }
    }

    var subtitle: String {
        switch self {
        case .again: return "< 10m"
        case .hard: return "1d"
        case .good: return "3d+"
        case .easy: return "7d+"
        }
    }

    var tint: Color {
        switch self {
        case .again: return .red
        case .hard: return .orange
        case .good: return Color(red: 0.16, green: 0.52, blue: 0.48)
        case .easy: return .blue
        }
    }
}

struct SRSReviewState: Codable, Hashable {
    let wordID: String
    var intervalDays: Int
    var easeFactor: Double
    var repetitionCount: Int
    var nextReviewDate: Date
    var lastReviewedDate: Date?

    var isDue: Bool {
        nextReviewDate <= Date()
    }

    var masteryLabel: String {
        if repetitionCount == 0 { return "New in Review" }
        if intervalDays >= 14 { return "Mature (\(intervalDays)d)" }
        if intervalDays >= 3 { return "Growing (\(intervalDays)d)" }
        return "Learning (\(max(1, intervalDays))d)"
    }
}

// MARK: - 3. Listening Models

enum ListeningFormat: String, Codable {
    case conversation = "Conversation"
    case announcement = "Public Announcement"
    case audioClip = "Radio & Everyday Clip"
}

struct TranscriptSegment: Identifiable, Codable, Hashable {
    let id: String
    let speaker: String?
    let timestampLabel: String
    let germanText: String
    let englishTranslation: String
    var audioFileName: String? = nil
}

enum ListeningQuestionKind: String, Codable {
    case mainIdea = "Main Idea"
    case detailChoice = "Detail Comprehension"
    case fillInBlank = "Fill in the Missing Word"
}

struct ListeningQuestion: Identifiable, Codable, Hashable {
    let id: String
    let kind: ListeningQuestionKind
    let prompt: String
    let sentenceWithBlank: String?
    let options: [String]
    let correctAnswer: String
    let explanation: String
}

struct ListeningTrack: Identifiable, Codable, Hashable {
    let id: String
    let titleGerman: String
    let titleEnglish: String
    let level: CEFRLevel
    let format: ListeningFormat
    let durationLabel: String
    let estimatedMinutes: Int
    let situationContext: String
    let segments: [TranscriptSegment]
    let questions: [ListeningQuestion]
    let sourceStatus: ContentSourceStatus
    var bundledAudioFileName: String? = nil
}

// MARK: - 4. Quizzes & Mini-Tests Models

enum QuizQuestionType: String, Codable {
    case multipleChoice = "Multiple Choice"
    case matching = "Matching Pairs"
    case fillInBlank = "Fill in the Blank"
    case sentenceOrdering = "Sentence Ordering"
}

struct MatchingPair: Identifiable, Codable, Hashable {
    var id: String { "\(german)-\(english)" }
    let german: String
    let english: String
}

struct QuizQuestion: Identifiable, Codable, Hashable {
    let id: String
    let skill: SkillCategory
    let level: CEFRLevel
    let type: QuizQuestionType
    let prompt: String
    let contextGerman: String?

    let options: [String]
    let correctOption: String
    let optionExplanations: [String: String]

    let matchingPairs: [MatchingPair]

    let scrambledTokens: [String]
    let correctOrderedSentence: String

    let generalExplanation: String
    let grammarRuleTag: String
}

struct QuizDeck: Identifiable, Codable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let level: CEFRLevel
    let primarySkill: SkillCategory
    let isWeeklyProgressTest: Bool
    let estimatedMinutes: Int
    let questions: [QuizQuestion]
}

struct QuizAttemptRecord: Identifiable, Codable, Hashable {
    let id: UUID
    let quizID: String
    let quizTitle: String
    let date: Date
    let score: Int
    let totalQuestions: Int
    let skillBreakdown: [SkillCategory: Double]

    var percentage: Int {
        guard totalQuestions > 0 else { return 0 }
        return Int((Double(score) / Double(totalQuestions) * 100.0).rounded())
    }
}

// MARK: - 5. Class Notes (Arranged by Date with Listening, Reading, Quiz, Vocabulary, and My Notes Sections)

enum ClassNoteTopicTab: String, CaseIterable, Identifiable {
    case listening = "Listening"
    case reading = "Reading"
    case quiz = "Quiz"
    case vocabulary = "Vocab"
    case notes = "Notes"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .listening: return "headphones"
        case .reading: return "book.pages.fill"
        case .quiz: return "checkmark.seal.fill"
        case .vocabulary: return "character.book.closed.fill"
        case .notes: return "square.and.pencil"
        }
    }

    var tint: Color {
        switch self {
        case .listening: return SkillCategory.listening.tintColor
        case .reading: return SkillCategory.reading.tintColor
        case .quiz: return SkillCategory.grammar.tintColor
        case .vocabulary: return SkillCategory.vocabulary.tintColor
        case .notes: return Color(red: 0.16, green: 0.52, blue: 0.48)
        }
    }
}

struct ParallelTranscriptPair: Identifiable, Codable, Hashable {
    let id: String
    let turnNumber: Int
    let speakerGerman: String
    let speakerEnglish: String
    let germanParagraphs: [String]
    let englishParagraphs: [String]
}

struct ClassNoteExpressionNote: Identifiable, Codable, Hashable {
    var id: String { germanExpression }
    let germanExpression: String
    let englishMeaning: String
    let exampleGerman: String?
    let exampleEnglish: String?
}

struct InterculturalCompetenceLevel: Identifiable, Codable, Hashable {
    var id: String { symbolTitle }
    let emoji: String
    let symbolTitle: String
    let descriptionEnglish: String
    let exampleEnglish: String
}

struct B2SpeakingQAItem: Identifiable, Codable, Hashable {
    let id: String
    let questionGerman: String
    let answerGerman: String
    let answerEnglish: String?
}

struct ClassNoteStudyGuide: Codable, Hashable {
    var summaryTitle: String
    var summaryPoints: [String]
    var summaryConclusion: String
    var keyExpressions: [ClassNoteExpressionNote]
    var competenceLevels: [InterculturalCompetenceLevel]
    var speakingQuestions: [B2SpeakingQAItem]
}

struct ClassNoteListeningSection: Codable, Hashable {
    var title: String
    var audioFileName: String
    var summaryNote: String
    var parallelTranscript: [ParallelTranscriptPair] = []
    var studyGuide: ClassNoteStudyGuide? = nil
    var userTranscriptGerman: String
    var userTranslationEnglish: String
    var comprehensionQuestions: [ListeningQuestion]
}

struct ClassNoteSession: Identifiable, Codable, Hashable {
    let id: String
    var dateISO: String             // e.g. "2026-11-30"
    var displayDateLabel: String    // e.g. "Today · 30 Nov 2026"
    var courseTitle: String         // e.g. "Erkundungen B2 · Kapitel 4A"
    var subtitle: String
    var level: CEFRLevel
    var teacherOrSourceTag: String

    // 4 Topics inside each Class Note Date Page:
    var listeningSection: ClassNoteListeningSection
    var readingPassage: ReadingPassage
    var quizQuestions: [QuizQuestion]
    var vocabularyItems: [VocabularyItem]
}

// MARK: - Daily Plan Task & Tabs

struct DailyPlanTask: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let skill: SkillCategory
    let level: CEFRLevel
    let estimatedMinutes: Int
    let isCompleted: Bool
    let targetTab: AppTab
}

enum AppTab: String, CaseIterable, Identifiable {
    case home = "Today"
    case classNotes = "Class Notes"
    case reading = "Reading"
    case vocabulary = "Vocab"
    case listening = "Listening"
    case quizzes = "Quizzes"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .home: return "sun.max.fill"
        case .classNotes: return "calendar.day.timeline.left"
        case .reading: return "book.pages.fill"
        case .vocabulary: return "character.book.closed.fill"
        case .listening: return "headphones"
        case .quizzes: return "checkmark.seal.fill"
        }
    }
}
