//
//  ClassNotesViews.swift
//  GermanApp
//
//  Class Notes module arranged by date.
//  Clicking a date opens the Class Note Detail Page with 4 topics:
//  1. Listening (plays bundled 17_erkundungen_b2_4A.mp3 with speed/scrub controls + editable transcript pad saved to SQLite)
//  2. Reading (interactive tap-word lookup + on-request English translations + comprehension questions)
//  3. Quiz (interactive class quiz with explanations)
//  4. Vocabulary (lesson vocabulary with noun articles/plurals, verb principal parts, audio, and 1-tap save to SRS)
//

import SwiftUI

struct ClassNotesHubView: View {
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService
    @State private var showingNewDateNoteSheet = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header Banner
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Your German class sessions arranged by date. Tap any date to open its Listening (MP3 + Transcript Pad), Reading, Quiz, and Vocabulary notes.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 4)

                    // Date Cards (Sorted newest date first)
                    ForEach(store.classNotesByDate) { session in
                        NavigationLink {
                            ClassNoteDateDetailView(
                                sessionID: session.id,
                                store: store,
                                speechService: speechService
                            )
                        } label: {
                            ClassNoteDateRowCard(session: session)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Class Notes · Notizen")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingNewDateNoteSheet = true
                    } label: {
                        Label("New Date Note", systemImage: "calendar.badge.plus")
                    }
                }
            }
            .sheet(isPresented: $showingNewDateNoteSheet) {
                CreateNewClassNoteDateSheet(store: store)
            }
        }
    }
}

private struct ClassNoteDateRowCard: View {
    let session: ClassNoteSession

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Date Pill + Level Badge
            HStack {
                Label(session.displayDateLabel, systemImage: "calendar")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color(red: 0.16, green: 0.52, blue: 0.48).opacity(0.16))
                    .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                    .clipShape(Capsule())

                Text(session.level.rawValue)
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 5)
                    .background(session.level.badgeColor.opacity(0.16))
                    .foregroundStyle(session.level.badgeColor)
                    .clipShape(Capsule())

                Spacer()

                if !session.listeningSection.audioFileName.isEmpty {
                    Label("MP3 Attached", systemImage: "waveform")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(SkillCategory.listening.tintColor)
                }
            }

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(session.courseTitle)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Text(session.subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                    Text(session.teacherOrSourceTag)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Image(systemName: "chevron.right.circle.fill")
                    .font(.title2)
                    .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
            }

            Divider()

            // 4 Topic Badges Preview
            HStack(spacing: 8) {
                ForEach(ClassNoteTopicTab.allCases) { topic in
                    HStack(spacing: 4) {
                        Image(systemName: topic.icon)
                            .font(.caption2)
                        Text(topic.rawValue)
                            .font(.caption2.weight(.semibold))
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(topic.tint.opacity(0.13))
                    .foregroundStyle(topic.tint)
                    .clipShape(Capsule())
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
    }
}

// MARK: - Class Note Detail Page (Opened when clicking a Date)

struct ClassNoteDateDetailView: View {
    let sessionID: String
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService

    @State private var selectedTopic: ClassNoteTopicTab = .listening

    // Transcript Editor States (Persisted in SQLite)
    @State private var draftGermanTranscript: String = ""
    @State private var draftEnglishNotes: String = ""
    @State private var showTranscriptSavedToast: Bool = false

    // Listening Question States
    @State private var listeningAnswers: [String: String] = [:]

    // Reading States
    @State private var revealedParagraphIDs: Set<String> = []
    @State private var selectedGlossaryEntry: WordGlossaryEntry? = nil
    @State private var readingAnswers: [String: Int] = [:]

    // Quiz States
    @State private var quizSelectedOptions: [String: String] = [:]
    @State private var quizMatchedEnglishByGerman: [String: [String: String]] = [:]
    @State private var quizSelectedGermanForMatch: [String: String] = [:]
    @State private var quizOrderedTokens: [String: [String]] = [:]
    @State private var quizRemainingTokens: [String: [String]] = [:]
    @State private var quizVerifiedQuestionIDs: Set<String> = []

    private var session: ClassNoteSession {
        store.classNotesByDate.first(where: { $0.id == sessionID }) ?? SampleContent.classNoteSessions[0]
    }

    var body: some View {
        VStack(spacing: 0) {
            // Top Date & Course Banner + 4-Topic Segmented Picker
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Label(session.displayDateLabel, systemImage: "calendar")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                    Text("· \(session.teacherOrSourceTag)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(session.level.rawValue)
                        .font(.caption.weight(.bold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(session.level.badgeColor.opacity(0.16))
                        .foregroundStyle(session.level.badgeColor)
                        .clipShape(Capsule())
                }

                // 4 Topics Picker: Listening | Reading | Quiz | Vocabulary
                Picker("Class Note Topic", selection: $selectedTopic) {
                    ForEach(ClassNoteTopicTab.allCases) { topic in
                        Text(topic.rawValue).tag(topic)
                    }
                }
                .pickerStyle(.segmented)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Color(.secondarySystemGroupedBackground))

            // Active Topic Content
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    switch selectedTopic {
                    case .listening:
                        listeningTopicView
                    case .reading:
                        readingTopicView
                    case .quiz:
                        quizTopicView
                    case .vocabulary:
                        vocabularyTopicView
                    }
                }
                .padding(16)
            }
            .background(Color(.systemGroupedBackground))
        }
        .navigationTitle(session.courseTitle)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            draftGermanTranscript = session.listeningSection.userTranscriptGerman
            draftEnglishNotes = session.listeningSection.userTranslationEnglish
            initializeQuizBuckets()
        }
        .onDisappear {
            speechService.stop()
        }
    }

    // MARK: - 1. LISTENING TOPIC (MP3 Player for 17_erkundungen_b2_4A.mp3 + Editable Transcript Pad)

    private var listeningTopicView: some View {
        let listening = session.listeningSection
        let isThisAudioPlaying = speechService.isSpeaking && speechService.currentSpokenID == session.id

        return VStack(alignment: .leading, spacing: 18) {
            // MP3 Audio Player Card
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Label("Listening · Hörverstehen", systemImage: "headphones")
                        .font(.caption.weight(.bold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(SkillCategory.listening.tintColor.opacity(0.15))
                        .foregroundStyle(SkillCategory.listening.tintColor)
                        .clipShape(Capsule())

                    Spacer()

                    if !listening.audioFileName.isEmpty {
                        Label(listening.audioFileName, systemImage: "music.note")
                            .font(.caption2.monospaced())
                            .foregroundStyle(.secondary)
                    }
                }

                Text(listening.title)
                    .font(.title3.bold())

                Text(listening.summaryNote)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                // Timeline Scrubber (Active when playing MP3 file)
                if speechService.isPlayingBundledAudioFile && speechService.audioDuration > 0 {
                    VStack(spacing: 4) {
                        Slider(
                            value: Binding(
                                get: { speechService.audioCurrentTime },
                                set: { newTime in speechService.seekAudio(to: newTime) }
                            ),
                            in: 0...max(1, speechService.audioDuration)
                        )
                        .tint(SkillCategory.listening.tintColor)

                        HStack {
                            Text(speechService.formatTimestamp(speechService.audioCurrentTime))
                                .font(.caption2.monospacedDigit())
                                .foregroundStyle(.secondary)
                            Spacer()
                            Text(speechService.formatTimestamp(speechService.audioDuration))
                                .font(.caption2.monospacedDigit())
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                // Playback Controls: Play/Stop, -10s, +10s, Speed Selector
                HStack(spacing: 12) {
                    Button {
                        if isThisAudioPlaying {
                            speechService.stop()
                        } else if !listening.audioFileName.isEmpty {
                            speechService.playBundledAudioFile(
                                named: listening.audioFileName,
                                id: session.id,
                                fallbackText: draftGermanTranscript.isEmpty ? listening.title : draftGermanTranscript
                            )
                        } else {
                            speechService.speakGerman(
                                draftGermanTranscript.isEmpty ? listening.title : draftGermanTranscript,
                                id: session.id
                            )
                        }
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: isThisAudioPlaying ? "stop.fill" : "play.fill")
                            Text(isThisAudioPlaying ? "Stop" : (listening.audioFileName.isEmpty ? "Play Audio" : "Play MP3"))
                                .font(.subheadline.weight(.bold))
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 12)
                        .background(SkillCategory.listening.tintColor)
                        .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)

                    if speechService.isPlayingBundledAudioFile {
                        Button {
                            speechService.skipAudio(by: -10)
                        } label: {
                            Image(systemName: "gobackward.10")
                                .font(.body.weight(.semibold))
                                .padding(10)
                                .background(Color(.tertiarySystemFill))
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Rewind 10 seconds")

                        Button {
                            speechService.skipAudio(by: 10)
                        } label: {
                            Image(systemName: "goforward.10")
                                .font(.body.weight(.semibold))
                                .padding(10)
                                .background(Color(.tertiarySystemFill))
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Forward 10 seconds")
                    }

                    Spacer()

                    Menu {
                        ForEach(speechService.availableSpeeds, id: \.self) { speed in
                            Button {
                                speechService.updateLivePlaybackSpeed(speed)
                            } label: {
                                HStack {
                                    Text(speechService.speedLabel(for: speed))
                                    if speechService.playbackSpeedMultiplier == speed {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "gauge.with.dots.needle.50percent")
                            Text(String(format: "%.2g×", speechService.playbackSpeedMultiplier))
                                .font(.caption.weight(.bold))
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(Color(.tertiarySystemFill))
                        .clipShape(Capsule())
                    }
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )

            // Editable Transcript & Notes Pad (So the user can type/paste the MP3 transcript anytime)
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Label("MP3 Transcript & Class Listening Notes", systemImage: "doc.text.fill")
                        .font(.headline)
                    Spacer()
                    Button {
                        store.updateClassNoteTranscript(
                            sessionID: session.id,
                            germanTranscript: draftGermanTranscript,
                            englishTranslation: draftEnglishNotes
                        )
                        withAnimation {
                            showTranscriptSavedToast = true
                        }
                    } label: {
                        Label("Save Transcript", systemImage: "checkmark.circle.fill")
                            .font(.caption.weight(.bold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(Color(red: 0.16, green: 0.52, blue: 0.48))
                            .foregroundStyle(.white)
                            .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                }

                Text("Paste or type the German transcript for `\(listening.audioFileName.isEmpty ? "this track" : listening.audioFileName)` below. Your changes are automatically saved to the SQLite database when you tap Save Transcript.")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 6) {
                    Text("German Transcript (Deutsch):")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)

                    TextEditor(text: $draftGermanTranscript)
                        .font(.system(size: 16 * store.comfortableReadingFontScale))
                        .frame(minHeight: 140)
                        .padding(8)
                        .scrollContentBackground(.hidden)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(Color(.tertiarySystemGroupedBackground))
                        )
                        .overlay(alignment: .topLeading) {
                            if draftGermanTranscript.isEmpty {
                                Text("Tap here to add or paste the German transcript for 10_erkundungen_b2_4A.mp3…")
                                    .font(.footnote)
                                    .foregroundStyle(.secondary.opacity(0.7))
                                    .padding(14)
                                    .allowsHitTesting(false)
                            }
                        }
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text("Optional English Translation / Class Takeaways:")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)

                    TextEditor(text: $draftEnglishNotes)
                        .font(.footnote)
                        .frame(minHeight: 80)
                        .padding(8)
                        .scrollContentBackground(.hidden)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(Color(.tertiarySystemGroupedBackground))
                        )
                        .overlay(alignment: .topLeading) {
                            if draftEnglishNotes.isEmpty {
                                Text("Add English summary notes, key idioms, or teacher comments…")
                                    .font(.caption)
                                    .foregroundStyle(.secondary.opacity(0.7))
                                    .padding(14)
                                    .allowsHitTesting(false)
                            }
                        }
                }

                if showTranscriptSavedToast {
                    HStack {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(.green)
                        Text("Transcript saved to SQLite for \(session.displayDateLabel).")
                            .font(.caption.weight(.semibold))
                        Spacer()
                    }
                    .padding(10)
                    .background(
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(Color.green.opacity(0.14))
                    )
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )

            // Listening Check Questions
            if !listening.comprehensionQuestions.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    Label("Class Listening Check", systemImage: "questionmark.circle.fill")
                        .font(.headline)

                    ForEach(Array(listening.comprehensionQuestions.enumerated()), id: \.element.id) { idx, q in
                        VStack(alignment: .leading, spacing: 8) {
                            Text("\(idx + 1). \(q.prompt)")
                                .font(.subheadline.weight(.semibold))

                            if let blank = q.sentenceWithBlank {
                                Text("„\(blank)“")
                                    .font(.footnote.italic())
                                    .padding(8)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(
                                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                                            .fill(Color(.secondarySystemGroupedBackground))
                                    )
                            }

                            ForEach(q.options, id: \.self) { opt in
                                let isSelected = listeningAnswers[q.id] == opt
                                let isCorrect = opt == q.correctAnswer

                                Button {
                                    listeningAnswers[q.id] = opt
                                } label: {
                                    HStack {
                                        Image(systemName: isSelected ? (isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill") : "circle")
                                            .foregroundStyle(isSelected ? (isCorrect ? .green : .red) : .secondary)
                                        Text(opt)
                                            .font(.footnote)
                                            .foregroundStyle(.primary)
                                            .multilineTextAlignment(.leading)
                                        Spacer()
                                    }
                                    .padding(10)
                                    .background(
                                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                                            .fill(isSelected ? (isCorrect ? Color.green.opacity(0.14) : Color.red.opacity(0.14)) : Color(.secondarySystemGroupedBackground))
                                    )
                                }
                                .buttonStyle(.plain)
                            }

                            if listeningAnswers[q.id] != nil {
                                Text(q.explanation)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(Color(.tertiarySystemGroupedBackground))
                        )
                    }
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(Color(.secondarySystemGroupedBackground))
                )
            }
        }
    }

    // MARK: - 2. READING TOPIC (Interactive Word Tap + On-Request Translation + Questions)

    private var readingTopicView: some View {
        let passage = session.readingPassage

        return VStack(alignment: .leading, spacing: 18) {
            VStack(alignment: .leading, spacing: 8) {
                SkillLevelBadgeRow(skill: .reading, level: passage.level, sourceStatus: .bundledOffline)
                Text(passage.titleGerman)
                    .font(.title3.bold())
                Text(passage.titleEnglish)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text("Tap any German word to view its English meaning, article, plural, verb forms, and example sentence.")
                    .font(.caption)
                    .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )

            ForEach(passage.paragraphs) { paragraph in
                VStack(alignment: .leading, spacing: 12) {
                    TappableGermanParagraphView(
                        text: paragraph.germanText,
                        passage: passage,
                        fontScale: store.comfortableReadingFontScale,
                        selectedEntry: $selectedGlossaryEntry
                    )

                    HStack {
                        Button {
                            withAnimation {
                                if revealedParagraphIDs.contains(paragraph.id) {
                                    revealedParagraphIDs.remove(paragraph.id)
                                } else {
                                    revealedParagraphIDs.insert(paragraph.id)
                                }
                            }
                        } label: {
                            Label(
                                revealedParagraphIDs.contains(paragraph.id) ? "Hide English translation" : "Show English translation",
                                systemImage: "translate"
                            )
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                        }
                        .buttonStyle(.plain)

                        Spacer()

                        Button {
                            speechService.speakGerman(paragraph.germanText, id: paragraph.id)
                        } label: {
                            Image(systemName: "speaker.wave.2")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .buttonStyle(.plain)
                    }

                    if revealedParagraphIDs.contains(paragraph.id) {
                        Text(paragraph.englishTranslation)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .padding(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(Color(.tertiarySystemGroupedBackground))
                            )
                    }
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(Color(.secondarySystemGroupedBackground))
                )
            }

            if let entry = selectedGlossaryEntry {
                TappedWordInspectorCard(
                    entry: entry,
                    speechService: speechService,
                    onSaveToReview: {
                        _ = store.saveGlossaryWordToReview(entry)
                    },
                    onClose: {
                        selectedGlossaryEntry = nil
                    }
                )
            }

            // Reading Questions
            VStack(alignment: .leading, spacing: 12) {
                Text("Reading Comprehension")
                    .font(.headline)

                ForEach(Array(passage.questions.enumerated()), id: \.element.id) { idx, q in
                    VStack(alignment: .leading, spacing: 8) {
                        Text("\(idx + 1). \(q.prompt)")
                            .font(.subheadline.weight(.semibold))

                        ForEach(Array(q.options.enumerated()), id: \.offset) { optIdx, optText in
                            let isSelected = readingAnswers[q.id] == optIdx
                            let isCorrect = q.correctIndex == optIdx

                            Button {
                                readingAnswers[q.id] = optIdx
                            } label: {
                                HStack {
                                    Image(systemName: isSelected ? (isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill") : "circle")
                                        .foregroundStyle(isSelected ? (isCorrect ? .green : .red) : .secondary)
                                    Text(optText)
                                        .font(.footnote)
                                        .foregroundStyle(.primary)
                                        .multilineTextAlignment(.leading)
                                    Spacer()
                                }
                                .padding(10)
                                .background(
                                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                                        .fill(isSelected ? (isCorrect ? Color.green.opacity(0.14) : Color.red.opacity(0.14)) : Color(.tertiarySystemGroupedBackground))
                                )
                            }
                            .buttonStyle(.plain)
                        }

                        if readingAnswers[q.id] != nil {
                            Text(q.explanation)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )
        }
    }

    // MARK: - 3. QUIZ TOPIC (Interactive Questions for This Class Date)

    private var quizTopicView: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Class Quiz · \(session.courseTitle)")
                    .font(.title3.bold())
                Text("Review the grammar structures and vocabulary covered on \(session.displayDateLabel).")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            ForEach(Array(session.quizQuestions.enumerated()), id: \.element.id) { index, question in
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Question \(index + 1) · \(question.type.rawValue)")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(question.skill.tintColor)
                        Spacer()
                        Text(question.grammarRuleTag)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }

                    Text(question.prompt)
                        .font(.subheadline.weight(.semibold))

                    if let ctx = question.contextGerman {
                        Text(ctx)
                            .font(.footnote.weight(.medium))
                            .padding(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(Color(.tertiarySystemGroupedBackground))
                            )
                    }

                    switch question.type {
                    case .multipleChoice, .fillInBlank:
                        ForEach(question.options, id: \.self) { opt in
                            let isSelected = quizSelectedOptions[question.id] == opt
                            let isRight = opt == question.correctOption

                            Button {
                                quizSelectedOptions[question.id] = opt
                                quizVerifiedQuestionIDs.insert(question.id)
                            } label: {
                                HStack {
                                    Image(systemName: isSelected ? (isRight ? "checkmark.circle.fill" : "xmark.circle.fill") : "circle")
                                        .foregroundStyle(isSelected ? (isRight ? .green : .red) : .secondary)
                                    Text(opt)
                                        .font(.footnote.weight(isSelected ? .semibold : .regular))
                                        .foregroundStyle(.primary)
                                    Spacer()
                                }
                                .padding(10)
                                .background(
                                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                                        .fill(isSelected ? (isRight ? Color.green.opacity(0.14) : Color.red.opacity(0.14)) : Color(.tertiarySystemGroupedBackground))
                                )
                            }
                            .buttonStyle(.plain)
                        }

                        if let chosen = quizSelectedOptions[question.id],
                           let reason = question.optionExplanations[chosen] {
                            Text(reason)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                    case .matching:
                        let pairs = question.matchingPairs
                        let currentMap = quizMatchedEnglishByGerman[question.id] ?? [:]
                        let activeGerman = quizSelectedGermanForMatch[question.id]

                        HStack(alignment: .top, spacing: 10) {
                            VStack(spacing: 8) {
                                ForEach(pairs) { pair in
                                    Button {
                                        quizSelectedGermanForMatch[question.id] = pair.german
                                    } label: {
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(pair.german)
                                                .font(.caption.bold())
                                            if let assigned = currentMap[pair.german] {
                                                Text("→ \(assigned)")
                                                    .font(.caption2)
                                                    .foregroundStyle(question.skill.tintColor)
                                            }
                                        }
                                        .padding(8)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .background(
                                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                                .fill(activeGerman == pair.german ? question.skill.tintColor.opacity(0.18) : Color(.tertiarySystemGroupedBackground))
                                        )
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            VStack(spacing: 8) {
                                ForEach(pairs.map(\.english), id: \.self) { eng in
                                    Button {
                                        if let g = activeGerman {
                                            var updated = currentMap
                                            updated[g] = eng
                                            quizMatchedEnglishByGerman[question.id] = updated
                                            quizSelectedGermanForMatch[question.id] = nil
                                            if updated.count == pairs.count {
                                                quizVerifiedQuestionIDs.insert(question.id)
                                            }
                                        }
                                    } label: {
                                        Text(eng)
                                            .font(.caption)
                                            .padding(8)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(
                                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                                    .fill(Color(.tertiarySystemGroupedBackground))
                                            )
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }

                    case .sentenceOrdering:
                        let ordered = quizOrderedTokens[question.id] ?? []
                        let remaining = quizRemainingTokens[question.id] ?? question.scrambledTokens

                        VStack(alignment: .leading, spacing: 8) {
                            WrappingWordFlowLayout(spacing: 6, lineSpacing: 6) {
                                ForEach(Array(ordered.enumerated()), id: \.offset) { idx, tok in
                                    Button {
                                        var ord = ordered
                                        let removed = ord.remove(at: idx)
                                        quizOrderedTokens[question.id] = ord
                                        var rem = remaining
                                        rem.append(removed)
                                        quizRemainingTokens[question.id] = rem
                                    } label: {
                                        Text(tok)
                                            .font(.caption.bold())
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 6)
                                            .background(question.skill.tintColor.opacity(0.18))
                                            .foregroundStyle(question.skill.tintColor)
                                            .clipShape(Capsule())
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(8)
                            .frame(maxWidth: .infinity, minHeight: 42, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(Color(.tertiarySystemGroupedBackground))
                            )

                            WrappingWordFlowLayout(spacing: 6, lineSpacing: 6) {
                                ForEach(Array(remaining.enumerated()), id: \.offset) { idx, tok in
                                    Button {
                                        var rem = remaining
                                        let picked = rem.remove(at: idx)
                                        quizRemainingTokens[question.id] = rem
                                        var ord = ordered
                                        ord.append(picked)
                                        quizOrderedTokens[question.id] = ord
                                        if rem.isEmpty {
                                            quizVerifiedQuestionIDs.insert(question.id)
                                        }
                                    } label: {
                                        Text(tok)
                                            .font(.caption)
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 6)
                                            .background(Color(.tertiarySystemFill))
                                            .clipShape(Capsule())
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }

                    if quizVerifiedQuestionIDs.contains(question.id) {
                        Text(question.generalExplanation)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(Color(.secondarySystemGroupedBackground))
                )
            }
        }
    }

    // MARK: - 4. VOCABULARY TOPIC (Class Vocabulary Cards + Save to SRS)

    private var vocabularyTopicView: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Class Vocabulary (\(session.vocabularyItems.count) words)")
                        .font(.title3.bold())
                    Text("Nouns show article & plural; verbs show infinitive & principal parts. Tap 'Review' on any card to add it to your Spaced Repetition list.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }

            ForEach(session.vocabularyItems) { item in
                VocabularyItemCard(
                    item: item,
                    isSavedInReview: store.isWordSaved(item.id),
                    srsState: store.savedWordStates[item.id],
                    speechService: speechService,
                    onToggleSave: {
                        if !store.allDatabaseVocabulary.contains(where: { $0.id == item.id }) {
                            store.addCustomVocabularyWord(item, addToReviewList: true)
                        } else {
                            store.toggleSavedWord(item.id)
                        }
                    }
                )
            }
        }
    }

    private func initializeQuizBuckets() {
        for q in session.quizQuestions where q.type == .sentenceOrdering {
            if quizRemainingTokens[q.id] == nil {
                var tokens = q.scrambledTokens.shuffled()
                if tokens.joined(separator: " ") == q.correctOrderedSentence && tokens.count > 1 {
                    tokens.reverse()
                }
                quizRemainingTokens[q.id] = tokens
                quizOrderedTokens[q.id] = []
            }
        }
    }
}

// MARK: - Create New Class Note Date Sheet

struct CreateNewClassNoteDateSheet: View {
    @ObservedObject var store: LearningStore
    @Environment(\.dismiss) private var dismiss

    @State private var selectedDate: Date = Date()
    @State private var courseTitle: String = "Erkundungen B2 · Kapitel 4B"
    @State private var subtitle: String = "Hörverstehen, Lesetext, Grammatik & Wortschatz"
    @State private var level: CEFRLevel = .b2
    @State private var audioFileName: String = "10_erkundungen_b2_4A.mp3"
    @State private var initialTranscript: String = ""

    private var formattedISODate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: selectedDate)
    }

    private var formattedDisplayDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM yyyy"
        return formatter.string(from: selectedDate)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Class Date & Topic") {
                    DatePicker("Class Date", selection: $selectedDate, displayedComponents: .date)
                    TextField("Course / Chapter Title", text: $courseTitle)
                    TextField("Subtitle", text: $subtitle)
                    Picker("CEFR Level", selection: $level) {
                        ForEach(CEFRLevel.allCases) { lvl in
                            Text(lvl.rawValue).tag(lvl)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Listening Audio & Initial Transcript") {
                    TextField("Audio filename (e.g., 10_erkundungen_b2_4A.mp3)", text: $audioFileName)
                    TextField("Optional German transcript (can also be added later)", text: $initialTranscript, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Add Class Date Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Create") {
                        let baseTemplate = SampleContent.classNoteSessions[0]
                        let newSession = ClassNoteSession(
                            id: "classnote-\(formattedISODate)-\(UUID().uuidString.prefix(4))",
                            dateISO: formattedISODate,
                            displayDateLabel: formattedDisplayDate,
                            courseTitle: courseTitle.isEmpty ? "German Class Note" : courseTitle,
                            subtitle: subtitle,
                            level: level,
                            teacherOrSourceTag: "Class Note · \(formattedDisplayDate)",
                            listeningSection: ClassNoteListeningSection(
                                title: "Hörverstehen · \(courseTitle)",
                                audioFileName: audioFileName,
                                summaryNote: "Class audio note for \(formattedDisplayDate). Edit your transcript below anytime.",
                                userTranscriptGerman: initialTranscript,
                                userTranslationEnglish: "",
                                comprehensionQuestions: baseTemplate.listeningSection.comprehensionQuestions
                            ),
                            readingPassage: baseTemplate.readingPassage,
                            quizQuestions: baseTemplate.quizQuestions,
                            vocabularyItems: baseTemplate.vocabularyItems
                        )
                        store.addOrUpdateClassNoteSession(newSession)
                        dismiss()
                    }
                    .fontWeight(.bold)
                }
            }
        }
    }
}
