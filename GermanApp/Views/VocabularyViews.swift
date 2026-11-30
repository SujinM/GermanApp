//
//  VocabularyViews.swift
//  GermanApp
//
//  MVVM Vocabulary & Spaced Repetition (SRS) Views backed by SQLiteCurriculumDatabase.
//  Includes:
//  - Topic browser & SQLite full-text search bar
//  - Noun article & plural display; Verb infinitive & common principal parts display
//  - Hybrid Audio playback (recorded .m4a/.mp3 if present, or on-device de-DE speech synthesis)
//  - "+ Add Word" creator sheet that saves custom German words directly to SQLite
//  - "DB & Audio Architecture" inspector sheet showing how to add bulk JSON words or audio files
//

import SwiftUI

enum VocabularySubMode: String, CaseIterable, Identifiable {
    case topics = "By Topic (SQLite)"
    case reviewQueue = "SRS Review List"

    var id: String { rawValue }
}

struct VocabularyHubView: View {
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService
    @StateObject private var viewModel = VocabularyViewModel()

    @State private var selectedMode: VocabularySubMode = .topics
    @State private var isRunningFlashcardSession: Bool = false

    private var filteredItems: [VocabularyItem] {
        viewModel.filteredItems(from: store)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Mode Picker: Topic Browser vs. Personal SRS Review Queue
                Picker("Vocabulary Mode", selection: $selectedMode) {
                    ForEach(VocabularySubMode.allCases) { subMode in
                        Text(subMode == .reviewQueue ? "Review List (\(store.dueReviewVocabularyItems.count) due)" : subMode.rawValue)
                            .tag(subMode)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Color(.systemGroupedBackground))

                if selectedMode == .topics {
                    topicBrowserContent
                } else {
                    personalReviewContent
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Vocabulary · Wortschatz")
            .searchable(
                text: $viewModel.searchQuery,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Search \(store.allDatabaseVocabulary.count) SQLite German words or English…"
            )
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        viewModel.showingDatabaseInspectorSheet = true
                    } label: {
                        Label("DB & Audio", systemImage: "cylinder.split.1x2.fill")
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Color(.tertiarySystemFill))
                            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                            .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("SQLite Database and Audio Guide")
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        viewModel.draftTopic = viewModel.selectedTopic
                        viewModel.draftLevel = store.selectedLevel
                        viewModel.showingCustomWordSheet = true
                    } label: {
                        Label("Add Word", systemImage: "plus.circle.fill")
                            .font(.caption.weight(.bold))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Color(red: 0.82, green: 0.45, blue: 0.18).opacity(0.15))
                            .foregroundStyle(Color(red: 0.82, green: 0.45, blue: 0.18))
                            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                            .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Add custom German word to SQLite database")
                }
            }
            .sheet(isPresented: $isRunningFlashcardSession) {
                SRSFlashcardSessionSheet(
                    store: store,
                    speechService: speechService
                )
            }
            .sheet(isPresented: $viewModel.showingCustomWordSheet) {
                AddCustomWordSheet(viewModel: viewModel, store: store, speechService: speechService)
            }
            .sheet(isPresented: $viewModel.showingDatabaseInspectorSheet) {
                DatabaseAndAudioGuideSheet(store: store)
            }
        }
    }

    // MARK: - Topic Browser Content

    private var topicBrowserContent: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Horizontal Topic Selector (when not searching across all topics)
                if viewModel.searchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(VocabularyTopic.allCases) { topic in
                                let isSelected = viewModel.selectedTopic == topic
                                let count = viewModel.countForTopic(topic, in: store)
                                Button {
                                    withAnimation(.spring(response: 0.25)) {
                                        viewModel.selectedTopic = topic
                                    }
                                } label: {
                                    HStack(spacing: 8) {
                                        Image(systemName: topic.iconName)
                                            .font(.subheadline)
                                        VStack(alignment: .leading, spacing: 1) {
                                            Text("\(topic.rawValue) (\(count))")
                                                .font(.caption.weight(.bold))
                                            Text(topic.germanSubtitle)
                                                .font(.caption2)
                                                .opacity(0.85)
                                        }
                                    }
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 10)
                                    .background(
                                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                                            .fill(
                                                isSelected
                                                    ? Color(red: 0.82, green: 0.45, blue: 0.18)
                                                    : Color(.secondarySystemGroupedBackground)
                                            )
                                    )
                                    .foregroundStyle(isSelected ? .white : .primary)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                }

                // Level Filter Row + Add Word Button
                HStack(spacing: 8) {
                    FilterPillButton(
                        title: "All Levels",
                        isSelected: viewModel.selectedLevelFilter == nil
                    ) {
                        viewModel.selectedLevelFilter = nil
                    }
                    ForEach(CEFRLevel.allCases) { level in
                        FilterPillButton(
                            title: level.rawValue,
                            isSelected: viewModel.selectedLevelFilter == level
                        ) {
                            viewModel.selectedLevelFilter = level
                        }
                    }
                    Spacer()
                    Text("\(filteredItems.count) words")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 16)

                // Vocabulary Cards
                VStack(spacing: 14) {
                    ForEach(filteredItems) { item in
                        VocabularyItemCard(
                            item: item,
                            isSavedInReview: store.isWordSaved(item.id),
                            srsState: store.savedWordStates[item.id],
                            speechService: speechService,
                            onToggleSave: {
                                withAnimation {
                                    store.toggleSavedWord(item.id)
                                }
                            },
                            onDeleteCustom: item.isUserCreated ? {
                                withAnimation {
                                    store.deleteCustomVocabularyWord(id: item.id)
                                }
                            } : nil
                        )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 20)
            }
            .padding(.top, 8)
        }
    }

    // MARK: - Personal Review Queue & Spaced Repetition Section

    private var personalReviewContent: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                // Spaced Repetition Banner Card
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Spaced Repetition (SRS)")
                                .font(.headline)
                                .foregroundStyle(.white)
                            Text("\(store.dueReviewVocabularyItems.count) due now · \(store.allSavedVocabularyItems.count) total in personal review list")
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.9))
                        }
                        Spacer()
                        Image(systemName: "arrow.triangle.2.circlepath.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white.opacity(0.9))
                    }

                    Text("Words you rate as 'Again' or 'Hard' reappear sooner, while 'Good' and 'Easy' expand the review interval to 3, 7, and 14+ days.")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.88))

                    Button {
                        isRunningFlashcardSession = true
                    } label: {
                        HStack {
                            Image(systemName: "rectangle.stack.fill")
                            Text(store.dueReviewVocabularyItems.isEmpty ? "Practice All Saved Words (\(store.allSavedVocabularyItems.count))" : "Start Due Review Session (\(store.dueReviewVocabularyItems.count))")
                                .font(.subheadline.weight(.bold))
                        }
                        .foregroundStyle(Color(red: 0.72, green: 0.36, blue: 0.12))
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: 46)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .disabled(store.allSavedVocabularyItems.isEmpty)
                }
                .padding(18)
                .background(
                    LinearGradient(
                        colors: [
                            Color(red: 0.82, green: 0.45, blue: 0.18),
                            Color(red: 0.65, green: 0.30, blue: 0.16)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

                // Saved Words List with Interval Status
                Text("Your Saved Review Words")
                    .font(.headline)

                ForEach(store.allSavedVocabularyItems) { item in
                    VocabularyItemCard(
                        item: item,
                        isSavedInReview: true,
                        srsState: store.savedWordStates[item.id],
                        speechService: speechService,
                        onToggleSave: {
                            withAnimation {
                                store.toggleSavedWord(item.id)
                            }
                        },
                        onDeleteCustom: item.isUserCreated ? {
                            withAnimation {
                                store.deleteCustomVocabularyWord(id: item.id)
                            }
                        } : nil
                    )
                }
            }
            .padding(16)
        }
    }
}

// MARK: - Rich Vocabulary Card (Nouns: Article + Plural, Verbs: Infinitive + Common Forms, Audio + Example)

struct VocabularyItemCard: View {
    let item: VocabularyItem
    let isSavedInReview: Bool
    let srsState: SRSReviewState?
    @ObservedObject var speechService: SpeechService
    let onToggleSave: () -> Void
    var onDeleteCustom: (() -> Void)? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Top Badge Row
            HStack(spacing: 8) {
                Text(item.partOfSpeech.rawValue)
                    .font(.caption2.weight(.bold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color(red: 0.82, green: 0.45, blue: 0.18).opacity(0.15))
                    .foregroundStyle(Color(red: 0.82, green: 0.45, blue: 0.18))
                    .clipShape(Capsule())

                Text(item.level.rawValue)
                    .font(.caption2.weight(.bold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(item.level.badgeColor.opacity(0.15))
                    .foregroundStyle(item.level.badgeColor)
                    .clipShape(Capsule())

                if item.isUserCreated {
                    Text("Custom SQLite")
                        .font(.caption2.weight(.semibold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color.purple.opacity(0.14))
                        .foregroundStyle(.purple)
                        .clipShape(Capsule())
                }

                if let state = srsState {
                    Text(state.isDue ? "Due Now" : state.masteryLabel)
                        .font(.caption2.weight(.semibold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background((state.isDue ? Color.orange : Color.green).opacity(0.15))
                        .foregroundStyle(state.isDue ? .orange : .green)
                        .clipShape(Capsule())
                }

                Spacer()

                if let onDeleteCustom = onDeleteCustom {
                    Button(role: .destructive, action: onDeleteCustom) {
                        Image(systemName: "trash")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Delete custom word")
                }

                Button(action: onToggleSave) {
                    Label(
                        isSavedInReview ? "Saved" : "Review",
                        systemImage: isSavedInReview ? "bookmark.fill" : "bookmark"
                    )
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(isSavedInReview ? Color(red: 0.82, green: 0.45, blue: 0.18) : .secondary)
                }
                .buttonStyle(.plain)
            }

            // Headword + Meaning + Pronunciation Audio Button
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.germanTerm)
                        .font(.title3.bold())
                    Text(item.englishMeaning)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.primary)
                    Text("Pronunciation guide: [\(item.phoneticHint)]")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Button {
                    speechService.speakGerman(item.germanTerm, id: item.id, audioFileName: item.audioFileName)
                } label: {
                    Image(systemName: speechService.isSpeaking && speechService.currentSpokenID == item.id ? "waveform.circle.fill" : "speaker.wave.2.circle.fill")
                        .font(.system(size: 36))
                        .foregroundStyle(Color(red: 0.82, green: 0.45, blue: 0.18))
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Play German pronunciation for \(item.germanTerm)")
            }

            // Grammar Details: Noun Article & Plural OR Verb Infinitive & Common Forms
            VStack(alignment: .leading, spacing: 6) {
                if item.partOfSpeech == .noun {
                    HStack(spacing: 12) {
                        if let article = item.article {
                            Label("Article: **\(article)**", systemImage: "tag.fill")
                                .font(.caption)
                        }
                        if let plural = item.pluralForm {
                            Label("Plural: **\(plural)**", systemImage: "square.stack.fill")
                                .font(.caption)
                        }
                    }
                    .foregroundStyle(.primary)
                } else if item.partOfSpeech == .verb {
                    if let inf = item.infinitive {
                        Label("Infinitive: **\(inf)**", systemImage: "character.textbox")
                            .font(.caption)
                    }
                    if let forms = item.commonVerbForms {
                        Label("Forms: **\(forms)**", systemImage: "arrow.triangle.2.circlepath")
                            .font(.caption)
                    }
                }

                if let note = item.grammarNote {
                    Text("Usage note: \(note)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(Color(.tertiarySystemGroupedBackground))
            )

            // Example Sentence with its own Audio Button
            HStack(alignment: .top, spacing: 10) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("„\(item.exampleGerman)“")
                        .font(.footnote.weight(.medium))
                    Text(item.exampleEnglish)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Button {
                    speechService.speakGerman(item.exampleGerman, id: "\(item.id)-example")
                } label: {
                    Image(systemName: "speaker.wave.2")
                        .font(.caption)
                        .padding(8)
                        .background(Color(.tertiarySystemFill))
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Play example sentence")
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
    }
}

// MARK: - Add Custom German Word Sheet (Writes directly to SQLite)

struct AddCustomWordSheet: View {
    @ObservedObject var viewModel: VocabularyViewModel
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("German Word & English Meaning") {
                    TextField("German term (e.g., die Besprechung / vereinbaren)", text: $viewModel.draftGermanTerm)
                    TextField("English meaning (e.g., meeting / to agree upon)", text: $viewModel.draftEnglishMeaning)

                    HStack {
                        Picker("CEFR Level", selection: $viewModel.draftLevel) {
                            ForEach(CEFRLevel.allCases) { level in
                                Text(level.rawValue).tag(level)
                            }
                        }
                        .pickerStyle(.segmented)
                    }

                    Picker("Topic", selection: $viewModel.draftTopic) {
                        ForEach(VocabularyTopic.allCases) { topic in
                            Text(topic.rawValue).tag(topic)
                        }
                    }

                    Picker("Part of Speech", selection: $viewModel.draftPartOfSpeech) {
                        ForEach(PartOfSpeechType.allCases) { pos in
                            Text(pos.rawValue).tag(pos)
                        }
                    }
                }

                if viewModel.draftPartOfSpeech == .noun {
                    Section("Noun Grammar (Article & Plural)") {
                        Picker("Article", selection: $viewModel.draftArticle) {
                            Text("der").tag("der")
                            Text("die").tag("die")
                            Text("das").tag("das")
                            Text("die (Pl.)").tag("die (Plural)")
                        }
                        .pickerStyle(.segmented)

                        TextField("Plural form (e.g., die Besprechungen)", text: $viewModel.draftPluralForm)
                    }
                } else if viewModel.draftPartOfSpeech == .verb {
                    Section("Verb Grammar (Infinitive & Common Forms)") {
                        TextField("Infinitive (e.g., vereinbaren)", text: $viewModel.draftInfinitive)
                        TextField("3rd-person Forms (e.g., vereinbart · vereinbarte · hat vereinbart)", text: $viewModel.draftCommonVerbForms)
                    }
                }

                Section("Example Sentence & Pronunciation") {
                    TextField("German example sentence", text: $viewModel.draftExampleGerman, axis: .vertical)
                        .lineLimit(2...4)
                    TextField("English translation of example", text: $viewModel.draftExampleEnglish, axis: .vertical)
                        .lineLimit(2...4)
                    TextField("Optional phonetic hint (e.g., beh-SHPRE-khoong)", text: $viewModel.draftPhoneticHint)
                    TextField("Optional bundled audio filename (e.g., besprechung.m4a)", text: $viewModel.draftAudioFileName)

                    if !viewModel.draftGermanTerm.isEmpty {
                        Button {
                            speechService.speakGerman(viewModel.draftGermanTerm, id: "preview-draft")
                        } label: {
                            Label("Test Pronunciation with On-Device German Voice", systemImage: "speaker.wave.2.fill")
                                .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                    }
                }

                Section("Spaced Repetition") {
                    Toggle("Add immediately to Personal SRS Review List", isOn: $viewModel.draftAddToSRS)
                }
            }
            .navigationTitle("Add Word to SQLite")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .buttonStyle(.plain)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        viewModel.saveCustomWord(into: store)
                        dismiss()
                    }
                    .fontWeight(.bold)
                    .buttonStyle(.plain)
                    .disabled(!viewModel.canSaveDraftWord)
                }
            }
        }
    }
}

// MARK: - SQLite Database & Hybrid Audio Architecture Inspector Sheet

struct DatabaseAndAudioGuideSheet: View {
    @ObservedObject var store: LearningStore
    @Environment(\.dismiss) private var dismiss
    @State private var exportedJSONPreview: String = ""
    @State private var importJSONInput: String = ""
    @State private var importStatusMessage: String? = nil

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    // Live SQLite Telemetry Card
                    VStack(alignment: .leading, spacing: 10) {
                        Label("Live SQLite3 Database Status", systemImage: "cylinder.split.1x2.fill")
                            .font(.headline)
                            .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))

                        HStack(spacing: 14) {
                            StatPill(title: "Total Words", value: "\(store.database.totalVocabularyCount())")
                            StatPill(title: "Custom Words", value: "\(store.database.userCreatedVocabularyCount())")
                            StatPill(title: "SRS Tracked", value: "\(store.savedWordStates.count)")
                        }

                        Text("Database file: `\(store.database.databasePath)`")
                            .font(.caption2.monospaced())
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(.secondarySystemGroupedBackground))
                    )

                    // Best Way to Add More German Words
                    VStack(alignment: .leading, spacing: 10) {
                        Label("How to Add More German Words (3 Ways)", systemImage: "character.book.closed.fill")
                            .font(.headline)

                        Text("""
1. **In-App Word Creator**: Tap **+ Add Word** in the top-right of the Vocabulary tab to add nouns (with `der/die/das` + plural) or verbs (with infinitive + principal parts) directly into SQLite.
2. **Tap Any Word While Reading**: Tap any German word in a Reading text and tap *Add to Personal Review List* to save it into SQLite.
3. **Bulk JSON Seed File**: Edit `Resources/german_curriculum_seed.json` or paste a JSON array below—`SQLiteCurriculumDatabase` automatically imports and indexes all entries on launch.
""")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(.secondarySystemGroupedBackground))
                    )

                    // Best Way to Add Audio Content
                    VStack(alignment: .leading, spacing: 10) {
                        Label("How the Hybrid Audio Engine Works", systemImage: "waveform.badge.mic")
                            .font(.headline)

                        Text("""
`SpeechService` uses a **2-tier Hybrid Audio Pipeline**:
• **Tier 1 (Recorded Native Audio `.m4a` / `.mp3`)**: Set `audioFileName` on any `VocabularyItem`, `TranscriptSegment`, or `ListeningTrack` and drop the `.m4a` or `.mp3` file into the Xcode bundle (or `Documents/AudioCache/`). `AVAudioPlayer` plays it with variable speed (`0.75×` to `1.25×`).
• **Tier 2 (Automatic On-Device `de-DE` Fallback)**: Whenever `audioFileName` is `nil`, `SpeechService` automatically synthesizes natural German pronunciation offline via Apple's `AVSpeechSynthesizer` (`de-DE`), so every word and custom sentence works immediately with zero external API keys.
""")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(.secondarySystemGroupedBackground))
                    )

                    // Export / Import JSON Section
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("JSON Bulk Import / Export")
                                .font(.headline)
                            Spacer()
                            Button("Load Current DB JSON") {
                                exportedJSONPreview = store.database.exportVocabularyAsJSON()
                            }
                            .font(.caption.weight(.semibold))
                            .buttonStyle(.plain)
                        }

                        if !exportedJSONPreview.isEmpty {
                            ScrollView(.horizontal) {
                                Text(exportedJSONPreview.prefix(1200) + (exportedJSONPreview.count > 1200 ? "\n… (truncated preview)" : ""))
                                    .font(.caption2.monospaced())
                                    .padding(10)
                            }
                            .frame(maxHeight: 160)
                            .background(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(Color(.tertiarySystemGroupedBackground))
                            )
                        }

                        if let msg = importStatusMessage {
                            Text(msg)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.green)
                        }
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(.secondarySystemGroupedBackground))
                    )
                }
                .padding(16)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("MVVM · SQLite & Audio")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

private struct StatPill: View {
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.title3.bold())
            Text(title)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color(.tertiarySystemGroupedBackground))
        )
    }
}

// MARK: - Spaced Repetition (SRS) Interactive Flashcard Session Sheet

struct SRSFlashcardSessionSheet: View {
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService
    @Environment(\.dismiss) private var dismiss

    @State private var sessionQueue: [VocabularyItem] = []
    @State private var currentIndex: Int = 0
    @State private var isAnswerRevealed: Bool = false
    @State private var reviewedCount: Int = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                if currentIndex < sessionQueue.count {
                    let currentItem = sessionQueue[currentIndex]

                    // Progress Header
                    HStack {
                        Text("Card \(currentIndex + 1) of \(sessionQueue.count)")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text(currentItem.level.rawValue)
                            .font(.caption.weight(.bold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(currentItem.level.badgeColor.opacity(0.16))
                            .foregroundStyle(currentItem.level.badgeColor)
                            .clipShape(Capsule())
                    }
                    .padding(.horizontal, 20)

                    ProgressView(value: Double(currentIndex), total: Double(max(1, sessionQueue.count)))
                        .tint(Color(red: 0.82, green: 0.45, blue: 0.18))
                        .padding(.horizontal, 20)

                    // Flashcard Body
                    VStack(spacing: 18) {
                        Text(currentItem.topic.rawValue)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)

                        Text(currentItem.germanTerm)
                            .font(.system(size: 28, weight: .bold))
                            .multilineTextAlignment(.center)

                        Button {
                            speechService.speakGerman(currentItem.germanTerm, id: "srs-\(currentItem.id)", audioFileName: currentItem.audioFileName)
                        } label: {
                            Label("Listen to Pronunciation", systemImage: "speaker.wave.2.fill")
                                .font(.caption.weight(.semibold))
                                .padding(.horizontal, 14)
                                .padding(.vertical, 8)
                                .background(Color(red: 0.82, green: 0.45, blue: 0.18).opacity(0.15))
                                .foregroundStyle(Color(red: 0.82, green: 0.45, blue: 0.18))
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)

                        if isAnswerRevealed {
                            Divider()

                            Text(currentItem.englishMeaning)
                                .font(.title3.weight(.semibold))
                                .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                                .multilineTextAlignment(.center)

                            if let article = currentItem.article, let plural = currentItem.pluralForm {
                                Text("Article: \(article) · Plural: \(plural)")
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(.secondary)
                            }
                            if let verbForms = currentItem.commonVerbForms {
                                Text(verbForms)
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(.secondary)
                            }

                            VStack(spacing: 4) {
                                Text("„\(currentItem.exampleGerman)“")
                                    .font(.footnote.weight(.medium))
                                    .multilineTextAlignment(.center)
                                Text(currentItem.exampleEnglish)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                            }
                            .padding(12)
                            .background(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(Color(.tertiarySystemGroupedBackground))
                            )
                        } else {
                            Spacer()
                            Text("Recall the English meaning, article/plural, or verb forms, then tap Reveal.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.center)
                            Spacer()
                        }
                    }
                    .padding(24)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .fill(Color(.secondarySystemGroupedBackground))
                    )
                    .padding(.horizontal, 20)

                    // Bottom Action Controls
                    if isAnswerRevealed {
                        VStack(spacing: 8) {
                            Text("How well did you remember this word?")
                                .font(.caption.weight(.medium))
                                .foregroundStyle(.secondary)

                            HStack(spacing: 10) {
                                ForEach(SRSQuality.allCases, id: \.rawValue) { quality in
                                    Button {
                                        store.recordSRSReview(for: currentItem.id, quality: quality)
                                        reviewedCount += 1
                                        withAnimation(.easeInOut(duration: 0.2)) {
                                            isAnswerRevealed = false
                                            currentIndex += 1
                                        }
                                    } label: {
                                        VStack(spacing: 2) {
                                            Text(quality.title)
                                                .font(.subheadline.weight(.bold))
                                            Text(quality.subtitle)
                                                .font(.caption2)
                                        }
                                        .foregroundStyle(.white)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 12)
                                        .background(quality.tint)
                                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 16)
                    } else {
                        Button {
                            withAnimation(.spring(response: 0.28)) {
                                isAnswerRevealed = true
                            }
                        } label: {
                            Text("Reveal Meaning & Grammar")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .frame(minHeight: 52)
                                .background(Color(red: 0.82, green: 0.45, blue: 0.18))
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        }
                        .buttonStyle(.plain)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 16)
                    }
                } else {
                    // Completion Summary
                    VStack(spacing: 16) {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 56))
                            .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))

                        Text("Spaced Repetition Complete!")
                            .font(.title2.bold())

                        Text("You reviewed \(reviewedCount) B1–B2 vocabulary items. Their next review intervals have been updated based on your recall.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)

                        Button {
                            dismiss()
                        } label: {
                            Text("Back to Vocabulary")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .frame(minHeight: 50)
                                .background(Color(red: 0.16, green: 0.52, blue: 0.48))
                                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                                .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        }
                        .buttonStyle(.plain)
                        .padding(.horizontal, 32)
                        .padding(.top, 8)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("SRS Review")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                    .buttonStyle(.plain)
                }
            }
            .onAppear {
                let due = store.dueReviewVocabularyItems
                sessionQueue = due.isEmpty ? store.allSavedVocabularyItems : due
            }
        }
    }
}

#Preview("Vocabulary Hub") {
    VocabularyHubView(
        store: LearningStore(inMemoryDefaultsOnly: true),
        speechService: SpeechService()
    )
}

#Preview("SRS Flashcard Session") {
    SRSFlashcardSessionSheet(
        store: LearningStore(inMemoryDefaultsOnly: true),
        speechService: SpeechService()
    )
}

#Preview("SQLite DB & Audio Guide") {
    DatabaseAndAudioGuideSheet(
        store: LearningStore(inMemoryDefaultsOnly: true)
    )
}
