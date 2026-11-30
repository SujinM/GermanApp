//
//  ClassNotesViews.swift
//  GermanApp
//
//  Polished Class Notes module arranged by date for iPhone 16 Pro.
//  Features:
//  - Professional Studio MP3 Player Console (`10_erkundungen_b2_4A.mp3`) with Play/Pause/Resume,
//    Restart, -30s / -10s / +10s / +30s skip buttons, timeline scrubber slider, and speed selector pills.
//  - Selectable Parallel German & English Transcript (`textSelection(.enabled)`) + 1-tap Copy DE / Copy EN
//    and "+ Add to Notes" buttons so important text can be copied and pasted into the Notes tab.
//  - 5-Topic Tabs inside each Class Note Date Page:
//      1. Listening (Parallel Transcript + Study Notes + Listening Check)
//      2. Reading (Interactive Word-Tap + On-Request Translation)
//      3. Quiz (Interactive Grammar & Vocabulary Quiz)
//      4. Vocab (22 Class Vocabulary Items + Save to SRS)
//      5. Notes (Dedicated Note-Taking Tab with German & English Note Boxes, Paste from Clipboard, and Save to SQLite)
//  - Every Button uses `.buttonStyle(.plain)` and explicit `.contentShape(RoundedRectangle(...))`
//    to remove iOS 27 default button capsule chrome.
//

import SwiftUI
import UIKit

enum ParallelTranscriptDisplayMode: String, CaseIterable, Identifiable {
    case sideBySide = "Side-by-Side"
    case stackedParallel = "Stacked"
    case germanOnly = "German Only"

    var id: String { rawValue }
}

enum ListeningSubSection: String, CaseIterable, Identifiable {
    case parallelTranscript = "Transcript"
    case studyNotes = "Study Notes"
    case listeningCheck = "Quiz Check"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .parallelTranscript: return "doc.text.fill"
        case .studyNotes: return "sparkles"
        case .listeningCheck: return "checkmark.bubble.fill"
        }
    }
}

struct ClassNotesHubView: View {
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService
    @State private var showingNewDateNoteSheet = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Your German class sessions arranged by date. Tap a date to open the Studio MP3 Player, Selectable Parallel German–English Transcript, B2 Study Notes, Reading, Quiz, Vocab, and your personal Notes tab.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 4)

                    ForEach(store.classNotesByDate) { session in
                        NavigationLink {
                            ClassNoteDateDetailView(
                                sessionID: session.id,
                                store: store,
                                speechService: speechService
                            )
                        } label: {
                            ClassNoteDateRowCard(session: session)
                                .contentShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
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
                        HStack(spacing: 4) {
                            Image(systemName: "calendar.badge.plus")
                            Text("New Date")
                                .font(.caption.weight(.semibold))
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color(red: 0.16, green: 0.52, blue: 0.48).opacity(0.15))
                        .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                    .buttonStyle(.plain)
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
        VStack(alignment: .leading, spacing: 14) {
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
                    Label(session.listeningSection.audioFileName, systemImage: "waveform.circle.fill")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(SkillCategory.listening.tintColor)
                }
            }

            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 5) {
                    Text(session.courseTitle)
                        .font(.title3.bold())
                        .foregroundStyle(.primary)
                        .multilineTextAlignment(.leading)

                    Text(session.subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)

                    Text("\(session.listeningSection.parallelTranscript.count) parallel interview turns · \(session.vocabularyItems.count) vocabulary words")
                        .font(.caption)
                        .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                }

                Spacer()

                Image(systemName: "arrow.right.circle.fill")
                    .font(.title2)
                    .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
            }

            Divider()

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(ClassNoteTopicTab.allCases) { topic in
                        HStack(spacing: 4) {
                            Image(systemName: topic.icon)
                                .font(.caption2)
                            Text(topic.rawValue)
                                .font(.caption2.weight(.semibold))
                        }
                        .padding(.horizontal, 9)
                        .padding(.vertical, 5)
                        .background(topic.tint.opacity(0.13))
                        .foregroundStyle(topic.tint)
                        .clipShape(Capsule())
                    }
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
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
    @State private var listeningSubSection: ListeningSubSection = .parallelTranscript
    @State private var transcriptDisplayMode: ParallelTranscriptDisplayMode = .sideBySide
    @State private var highlightedTurnID: String? = "turn-1"
    @State private var isPlayerMinimized: Bool = false

    // Personal Notes Tab State (Saved in SQLite)
    @State private var draftGermanTranscript: String = ""
    @State private var draftEnglishNotes: String = ""
    @State private var showNotesSavedBanner: Bool = false
    @State private var copiedStatusToast: String? = nil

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
            // Top Date Header + Custom 5-Topic Tab Bar (Listening | Reading | Quiz | Vocab | Notes)
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Label(session.displayDateLabel, systemImage: "calendar")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                    Text("· \(session.teacherOrSourceTag)")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                    Spacer()
                    Text(session.level.rawValue)
                        .font(.caption.weight(.bold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(session.level.badgeColor.opacity(0.16))
                        .foregroundStyle(session.level.badgeColor)
                        .clipShape(Capsule())
                }

                // Equal-Size 5-Topic Tab Bar (Listening | Reading | Quiz | Vocab | Notes)
                HStack(spacing: 6) {
                    ForEach(ClassNoteTopicTab.allCases) { topic in
                        let isSelected = selectedTopic == topic
                        Button {
                            withAnimation(.spring(response: 0.25)) {
                                selectedTopic = topic
                            }
                        } label: {
                            VStack(spacing: 3) {
                                Image(systemName: topic.icon)
                                    .font(.system(size: 13, weight: .bold))
                                Text(topic.rawValue)
                                    .font(.system(size: 11, weight: .bold))
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.85)
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(isSelected ? topic.tint : Color(.tertiarySystemGroupedBackground))
                            )
                            .foregroundStyle(isSelected ? .white : .primary)
                            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Color(.secondarySystemGroupedBackground))

            // Professional Studio MP3 Console Dock (or On-Device German Voice Player when no MP3 file is attached)
            if selectedTopic == .listening || selectedTopic == .notes {
                if !session.listeningSection.audioFileName.isEmpty {
                    professionalStudioMP3PlayerCard
                        .padding(.horizontal, 12)
                        .padding(.top, 8)
                        .padding(.bottom, 4)
                        .background(Color(.systemGroupedBackground))
                } else {
                    onDeviceVoiceConsoleCard
                        .padding(.horizontal, 12)
                        .padding(.top, 8)
                        .padding(.bottom, 4)
                        .background(Color(.systemGroupedBackground))
                }
            }

            if let toast = copiedStatusToast {
                HStack(spacing: 8) {
                    Image(systemName: "doc.on.clipboard.fill")
                        .font(.caption)
                        .foregroundStyle(.white)
                    Text(toast)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white)
                    Spacer()
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color(red: 0.16, green: 0.52, blue: 0.48))
                .padding(.horizontal, 16)
                .padding(.top, 4)
            }

            // Main Scrollable Area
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
                    case .notes:
                        dedicatedTakingNotesTabView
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
            speechService.preloadBundledAudioIfNeeded(
                named: session.listeningSection.audioFileName,
                id: session.id
            )
            initializeQuizBuckets()
        }
    }

    // MARK: - Professional Studio MP3 Player Console

    private var professionalStudioMP3PlayerCard: some View {
        let listening = session.listeningSection
        let isPlaying = speechService.isSpeaking && speechService.loadedAudioFileName == listening.audioFileName
        let isPaused = speechService.isPaused && speechService.loadedAudioFileName == listening.audioFileName
        let duration = max(1, speechService.audioDuration)
        let current = min(duration, speechService.audioCurrentTime)
        let remaining = max(0, duration - current)

        return VStack(spacing: 12) {
            // Top Track Header Bar
            HStack(spacing: 12) {
                // Studio Disc / Waveform Emblem
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.22, green: 0.72, blue: 0.68),
                                    Color(red: 0.24, green: 0.42, blue: 0.76)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 42, height: 42)

                    Image(systemName: isPlaying ? "waveform" : "headphones")
                        .font(.headline.bold())
                        .foregroundStyle(.white)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(listening.title)
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(.white)
                        .lineLimit(1)

                    HStack(spacing: 6) {
                        Text(listening.audioFileName)
                            .font(.caption2.monospaced())
                            .foregroundStyle(.white.opacity(0.78))
                        Text("•")
                            .font(.caption2)
                            .foregroundStyle(.white.opacity(0.5))
                        Text(isPlaying ? "Playing" : (isPaused ? "Paused" : "Ready"))
                            .font(.caption2.weight(.bold))
                            .foregroundStyle(isPlaying ? Color(red: 0.45, green: 0.96, blue: 0.78) : .white.opacity(0.85))
                    }
                }

                Spacer()

                // Compact Minimize / Expand Button
                Button {
                    withAnimation(.spring(response: 0.26)) {
                        isPlayerMinimized.toggle()
                    }
                } label: {
                    HStack(spacing: 4) {
                        Text(isPlayerMinimized ? "Expand" : "Compact")
                            .font(.caption2.weight(.bold))
                        Image(systemName: isPlayerMinimized ? "chevron.down" : "chevron.up")
                            .font(.caption2.weight(.bold))
                    }
                    .foregroundStyle(.white.opacity(0.9))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.14))
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .contentShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
                .buttonStyle(.plain)
            }

            if !isPlayerMinimized {
                // Interactive Scrubber Slider + Elapsed & Remaining Time
                VStack(spacing: 4) {
                    Slider(
                        value: Binding(
                            get: { current },
                            set: { newTime in
                                speechService.preloadBundledAudioIfNeeded(named: listening.audioFileName, id: session.id)
                                speechService.seekAudio(to: newTime)
                            }
                        ),
                        in: 0...duration
                    )
                    .tint(Color(red: 0.35, green: 0.88, blue: 0.78))

                    HStack {
                        Text(speechService.formatTimestamp(current))
                            .font(.caption2.monospacedDigit().weight(.bold))
                            .foregroundStyle(.white.opacity(0.92))
                        Spacer()
                        Text("-\(speechService.formatTimestamp(remaining)) / \(speechService.formatTimestamp(duration))")
                            .font(.caption2.monospacedDigit())
                            .foregroundStyle(.white.opacity(0.75))
                    }
                }

                // Balanced Studio Transport Controls Row
                HStack(spacing: 12) {
                    // Restart from beginning (42x42)
                    Button {
                        speechService.preloadBundledAudioIfNeeded(named: listening.audioFileName, id: session.id)
                        speechService.restartAudio()
                    } label: {
                        Image(systemName: "backward.end.fill")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(.white.opacity(0.92))
                            .frame(width: 42, height: 42)
                            .background(Color.white.opacity(0.14))
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Restart from beginning")

                    // Move Backward -15s (44x42)
                    Button {
                        speechService.preloadBundledAudioIfNeeded(named: listening.audioFileName, id: session.id)
                        speechService.skipAudio(by: -15)
                    } label: {
                        Image(systemName: "gobackward.15")
                            .font(.title3.weight(.bold))
                            .foregroundStyle(.white)
                            .frame(width: 46, height: 42)
                            .background(Color.white.opacity(0.18))
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Move backward 15 seconds")

                    // Wide Primary Center Play / Pause / Resume Button (Plenty of room for text)
                    Button {
                        speechService.togglePlayPauseBundledAudio(
                            named: listening.audioFileName,
                            id: session.id,
                            fallbackText: listening.title
                        )
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                                .font(.headline.bold())
                            Text(isPlaying ? "Pause" : (isPaused ? "Resume" : "Play"))
                                .font(.subheadline.weight(.heavy))
                                .lineLimit(1)
                                .fixedSize(horizontal: true, vertical: false)
                        }
                        .foregroundStyle(Color(red: 0.08, green: 0.16, blue: 0.24))
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.42, green: 0.94, blue: 0.82),
                                    Color(red: 0.24, green: 0.80, blue: 0.72)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)

                    // Move Forward +15s (44x42)
                    Button {
                        speechService.preloadBundledAudioIfNeeded(named: listening.audioFileName, id: session.id)
                        speechService.skipAudio(by: 15)
                    } label: {
                        Image(systemName: "goforward.15")
                            .font(.title3.weight(.bold))
                            .foregroundStyle(.white)
                            .frame(width: 46, height: 42)
                            .background(Color.white.opacity(0.18))
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Move forward 15 seconds")

                    // Stop / Reset (42x42)
                    Button {
                        speechService.stop()
                        speechService.preloadBundledAudioIfNeeded(named: listening.audioFileName, id: session.id)
                    } label: {
                        Image(systemName: "stop.fill")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(.white.opacity(0.92))
                            .frame(width: 42, height: 42)
                            .background(Color.white.opacity(0.14))
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Stop and reset")
                }

                // Equal-Sized Playback Speed Selector Strip (0.75x | 0.9x | 1.0x | 1.15x | 1.25x)
                HStack(spacing: 6) {
                    ForEach(speechService.availableSpeeds, id: \.self) { speed in
                        let isSelectedSpeed = speechService.playbackSpeedMultiplier == speed
                        Button {
                            speechService.updateLivePlaybackSpeed(speed)
                        } label: {
                            Text(String(format: "%.2g×", speed))
                                .font(.caption.weight(.bold))
                                .lineLimit(1)
                                .foregroundStyle(isSelectedSpeed ? Color(red: 0.08, green: 0.16, blue: 0.24) : .white.opacity(0.88))
                                .frame(maxWidth: .infinity)
                                .frame(height: 30)
                                .background(
                                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                                        .fill(isSelectedSpeed ? Color(red: 0.42, green: 0.94, blue: 0.82) : Color.white.opacity(0.12))
                                )
                                .contentShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.09, green: 0.17, blue: 0.26),
                            Color(red: 0.12, green: 0.25, blue: 0.34)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .shadow(color: Color.black.opacity(0.15), radius: 8, x: 0, y: 4)
    }

    // MARK: - On-Device Voice Console (For Text/Email Class Notes like 29 Nov 2026)

    private var onDeviceVoiceConsoleCard: some View {
        let listening = session.listeningSection
        let isSpeakingThis = speechService.isSpeaking && speechService.currentSpokenID == session.id
        let fullGermanText = listening.parallelTranscript
            .flatMap(\.germanParagraphs)
            .joined(separator: " ")

        return VStack(spacing: 10) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.16, green: 0.52, blue: 0.48),
                                    Color(red: 0.25, green: 0.38, blue: 0.68)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 40, height: 40)

                    Image(systemName: isSpeakingThis ? "waveform" : "envelope.open.fill")
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(listening.title)
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                    Text("On-Device German Voice (`de-DE`) · Parallel Text Below")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.78))
                }

                Spacer()

                Button {
                    if isSpeakingThis {
                        speechService.stop()
                    } else {
                        speechService.speakGerman(fullGermanText, id: session.id)
                    }
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: isSpeakingThis ? "stop.fill" : "play.fill")
                            .font(.caption.bold())
                        Text(isSpeakingThis ? "Stop" : "Listen Aloud")
                            .font(.caption.weight(.heavy))
                            .lineLimit(1)
                            .fixedSize(horizontal: true, vertical: false)
                    }
                    .foregroundStyle(Color(red: 0.08, green: 0.16, blue: 0.24))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 9)
                    .background(Color(red: 0.42, green: 0.94, blue: 0.82))
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                }
                .buttonStyle(.plain)
            }

            HStack(spacing: 6) {
                ForEach(speechService.availableSpeeds, id: \.self) { speed in
                    let isSelectedSpeed = speechService.playbackSpeedMultiplier == speed
                    Button {
                        speechService.updateLivePlaybackSpeed(speed)
                    } label: {
                        Text(String(format: "%.2g×", speed))
                            .font(.caption.weight(.bold))
                            .lineLimit(1)
                            .foregroundStyle(isSelectedSpeed ? Color(red: 0.08, green: 0.16, blue: 0.24) : .white.opacity(0.88))
                            .frame(maxWidth: .infinity)
                            .frame(height: 28)
                            .background(
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(isSelectedSpeed ? Color(red: 0.42, green: 0.94, blue: 0.82) : Color.white.opacity(0.12))
                            )
                            .contentShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.09, green: 0.17, blue: 0.26),
                            Color(red: 0.12, green: 0.25, blue: 0.34)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }

    // MARK: - 1. LISTENING TOPIC (Parallel Transcript + Study Notes + Listening Check)

    private var listeningTopicView: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Equal-Sized Sub-Navigation Pills (Transcript | Study Notes | Quiz Check)
            HStack(spacing: 8) {
                ForEach(ListeningSubSection.allCases) { sub in
                    let isSelected = listeningSubSection == sub
                    Button {
                        withAnimation(.easeInOut(duration: 0.18)) {
                            listeningSubSection = sub
                        }
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: sub.icon)
                                .font(.system(size: 12, weight: .bold))
                            Text(sub.rawValue)
                                .font(.system(size: 12, weight: .bold))
                                .lineLimit(1)
                                .minimumScaleFactor(0.85)
                        }
                        .foregroundStyle(isSelected ? .white : .primary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 38)
                        .background(
                            RoundedRectangle(cornerRadius: 11, style: .continuous)
                                .fill(isSelected ? SkillCategory.listening.tintColor : Color(.secondarySystemGroupedBackground))
                        )
                        .contentShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }

            switch listeningSubSection {
            case .parallelTranscript:
                parallelTranscriptComparisonView
            case .studyNotes:
                structuredStudyNotesView
            case .listeningCheck:
                listeningCheckView
            }
        }
    }

    // MARK: - Selectable Parallel German & English Transcript View

    private var parallelTranscriptComparisonView: some View {
        let turns = session.listeningSection.parallelTranscript

        return VStack(alignment: .leading, spacing: 14) {
            // Layout Mode Bar + Text Selection Hint
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 6) {
                    Image(systemName: "selection.pin.in.out")
                        .font(.caption)
                        .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                    Text("Long-press any German or English sentence to select & copy text, or tap **Copy DE** / **+ Note** on any block.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                HStack(spacing: 8) {
                    ForEach(ParallelTranscriptDisplayMode.allCases) { mode in
                        let isSelected = transcriptDisplayMode == mode
                        Button {
                            withAnimation(.easeInOut(duration: 0.18)) {
                                transcriptDisplayMode = mode
                            }
                        } label: {
                            Text(mode.rawValue)
                                .font(.system(size: 12, weight: .bold))
                                .lineLimit(1)
                                .minimumScaleFactor(0.85)
                                .frame(maxWidth: .infinity)
                                .frame(height: 34)
                                .background(
                                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                                        .fill(isSelected ? Color(red: 0.16, green: 0.52, blue: 0.48) : Color(.secondarySystemGroupedBackground))
                                )
                                .foregroundStyle(isSelected ? .white : .primary)
                                .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            // Column Headers when in Side-by-Side Mode
            if transcriptDisplayMode == .sideBySide {
                HStack(spacing: 12) {
                    HStack(spacing: 5) {
                        Text("🇩🇪")
                        Text("DEUTSCH (SELECTABLE)")
                            .font(.caption2.weight(.heavy))
                            .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    HStack(spacing: 5) {
                        Text("🇬🇧")
                        Text("ENGLISH (PARALLEL)")
                            .font(.caption2.weight(.heavy))
                            .foregroundStyle(SkillCategory.listening.tintColor)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(Color(.secondarySystemGroupedBackground))
                )
            }

            // Parallel Dialogue Turn Cards
            ForEach(turns) { turn in
                let isHighlighted = highlightedTurnID == turn.id
                let isModerator = turn.speakerGerman.lowercased().contains("moderator")
                let speakerAccent = isModerator ? Color(red: 0.25, green: 0.38, blue: 0.68) : Color(red: 0.16, green: 0.52, blue: 0.48)

                VStack(alignment: .leading, spacing: 12) {
                    // Turn Header Bar + Copy & Send-to-Notes Action Pills
                    HStack(spacing: 8) {
                        Button {
                            withAnimation(.easeInOut(duration: 0.18)) {
                                highlightedTurnID = turn.id
                            }
                        } label: {
                            HStack(spacing: 6) {
                                Text("#\(turn.turnNumber)")
                                    .font(.caption2.weight(.heavy).monospacedDigit())
                                    .padding(.horizontal, 7)
                                    .padding(.vertical, 3)
                                    .background(speakerAccent.opacity(0.16))
                                    .foregroundStyle(speakerAccent)
                                    .clipShape(Capsule())

                                Text(turn.speakerGerman)
                                    .font(.subheadline.weight(.bold))
                                    .foregroundStyle(speakerAccent)
                            }
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)

                        Spacer()

                        // 1-Tap Copy German Text to Clipboard
                        Button {
                            let joinedDE = turn.germanParagraphs.joined(separator: "\n\n")
                            UIPasteboard.general.string = joinedDE
                            triggerCopiedToast("Copied Turn #\(turn.turnNumber) German text to clipboard")
                        } label: {
                            HStack(spacing: 3) {
                                Image(systemName: "doc.on.doc")
                                Text("Copy DE")
                            }
                            .font(.caption2.weight(.semibold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 5)
                            .background(Color(.tertiarySystemFill))
                            .foregroundStyle(.primary)
                            .clipShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
                            .contentShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
                        }
                        .buttonStyle(.plain)

                        // 1-Tap Append to My Notes Box
                        Button {
                            appendTurnToPersonalNotes(turn)
                        } label: {
                            HStack(spacing: 3) {
                                Image(systemName: "plus.square.on.square")
                                Text("+ Note")
                            }
                            .font(.caption2.weight(.bold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 5)
                            .background(Color(red: 0.16, green: 0.52, blue: 0.48).opacity(0.15))
                            .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                            .clipShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
                            .contentShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }

                    // Paragraph-by-Paragraph Parallel Alignment (With Native iOS Text Selection Enabled)
                    let pairCount = max(turn.germanParagraphs.count, turn.englishParagraphs.count)
                    ForEach(0..<pairCount, id: \.self) { pIndex in
                        let deText = pIndex < turn.germanParagraphs.count ? turn.germanParagraphs[pIndex] : ""
                        let enText = pIndex < turn.englishParagraphs.count ? turn.englishParagraphs[pIndex] : ""

                        switch transcriptDisplayMode {
                        case .sideBySide:
                            HStack(alignment: .top, spacing: 12) {
                                Text(deText)
                                    .font(.system(size: 14.5 * store.comfortableReadingFontScale, weight: .medium))
                                    .foregroundStyle(.primary)
                                    .textSelection(.enabled)
                                    .frame(maxWidth: .infinity, alignment: .leading)

                                Divider()

                                Text(enText)
                                    .font(.system(size: 14 * store.comfortableReadingFontScale))
                                    .foregroundStyle(.secondary)
                                    .textSelection(.enabled)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .padding(.vertical, 4)

                        case .stackedParallel:
                            VStack(alignment: .leading, spacing: 6) {
                                Text(deText)
                                    .font(.system(size: 16 * store.comfortableReadingFontScale, weight: .medium))
                                    .foregroundStyle(.primary)
                                    .textSelection(.enabled)

                                Text(enText)
                                    .font(.system(size: 14.5 * store.comfortableReadingFontScale))
                                    .foregroundStyle(.secondary)
                                    .textSelection(.enabled)
                                    .padding(8)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(
                                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                                            .fill(Color(.tertiarySystemGroupedBackground))
                                    )
                            }
                            .padding(.vertical, 2)

                        case .germanOnly:
                            Text(deText)
                                .font(.system(size: 16 * store.comfortableReadingFontScale, weight: .medium))
                                .foregroundStyle(.primary)
                                .textSelection(.enabled)
                                .padding(.vertical, 2)
                        }

                        if pIndex + 1 < pairCount {
                            Divider()
                                .opacity(0.45)
                        }
                    }
                }
                .padding(14)
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(Color(.secondarySystemGroupedBackground))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(isHighlighted ? speakerAccent : Color.clear, lineWidth: 2)
                )
            }
        }
    }

    // MARK: - 5. DEDICATED TAKING NOTES TAB ("Notes") WITH SAVE OPTION

    private var dedicatedTakingNotesTabView: some View {
        VStack(alignment: .leading, spacing: 18) {
            // Header & Save Bar
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .center) {
                    VStack(alignment: .leading, spacing: 2) {
                        Label("Class Notes & Study Box", systemImage: "square.and.pencil")
                            .font(.title3.bold())
                            .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                        Text("Copy sentences from the Parallel Transcript or type your own German & English notes below, then tap **Save Notes**.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Button {
                        savePersonalNotesToSQLite()
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "checkmark.circle.fill")
                            Text("Save Notes")
                                .font(.subheadline.weight(.bold))
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color(red: 0.16, green: 0.52, blue: 0.48))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }

                if showNotesSavedBanner {
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(.green)
                        Text("Your notes for \(session.displayDateLabel) have been saved to the SQLite database.")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.primary)
                        Spacer()
                    }
                    .padding(12)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color.green.opacity(0.15))
                    )
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )

            // Box 1: German Notes / Copied Transcript Excerpts Box
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Label("German Notes & Important Excerpts (Deutsch)", systemImage: "text.quote")
                        .font(.subheadline.weight(.bold))

                    Spacer()

                    Button {
                        if let clip = UIPasteboard.general.string, !clip.isEmpty {
                            if draftGermanTranscript.isEmpty {
                                draftGermanTranscript = clip
                            } else {
                                draftGermanTranscript += "\n\n" + clip
                            }
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "doc.on.clipboard")
                            Text("Paste Clipboard")
                        }
                        .font(.caption2.weight(.bold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color(.tertiarySystemFill))
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        .contentShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    }
                    .buttonStyle(.plain)

                    if !draftGermanTranscript.isEmpty {
                        Button {
                            UIPasteboard.general.string = draftGermanTranscript
                            triggerCopiedToast("Copied your German notes to clipboard")
                        } label: {
                            Image(systemName: "doc.on.doc")
                                .font(.caption)
                                .padding(7)
                                .background(Color(.tertiarySystemFill))
                                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                                .contentShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }
                }

                TextEditor(text: $draftGermanTranscript)
                    .font(.system(size: 16 * store.comfortableReadingFontScale))
                    .frame(minHeight: 190)
                    .padding(10)
                    .scrollContentBackground(.hidden)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(Color(.tertiarySystemGroupedBackground))
                    )
                    .overlay(alignment: .topLeading) {
                        if draftGermanTranscript.isEmpty {
                            Text("Paste copied sentences from the Parallel Transcript here, or write your own German class sentences and B2 Redemittel…")
                                .font(.footnote)
                                .foregroundStyle(.secondary.opacity(0.75))
                                .padding(16)
                                .allowsHitTesting(false)
                        }
                    }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )

            // Box 2: English Meaning, Grammar Takeaways & Homework Box
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Label("English Translations, Takeaways & Exam Points", systemImage: "lightbulb.fill")
                        .font(.subheadline.weight(.bold))

                    Spacer()

                    Button {
                        if let clip = UIPasteboard.general.string, !clip.isEmpty {
                            if draftEnglishNotes.isEmpty {
                                draftEnglishNotes = clip
                            } else {
                                draftEnglishNotes += "\n\n" + clip
                            }
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "doc.on.clipboard")
                            Text("Paste")
                        }
                        .font(.caption2.weight(.bold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color(.tertiarySystemFill))
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        .contentShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }

                TextEditor(text: $draftEnglishNotes)
                    .font(.system(size: 15 * store.comfortableReadingFontScale))
                    .frame(minHeight: 140)
                    .padding(10)
                    .scrollContentBackground(.hidden)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(Color(.tertiarySystemGroupedBackground))
                    )
                    .overlay(alignment: .topLeading) {
                        if draftEnglishNotes.isEmpty {
                            Text("Write your English summary points, grammar reminders (e.g., Kopf – Herz – Hände), or teacher feedback…")
                                .font(.footnote)
                                .foregroundStyle(.secondary.opacity(0.75))
                                .padding(16)
                                .allowsHitTesting(false)
                        }
                    }

                // Bottom Full-Width Save Button
                Button {
                    savePersonalNotesToSQLite()
                } label: {
                    HStack {
                        Image(systemName: "externaldrive.fill.badge.checkmark")
                        Text("Save Notes to SQLite Database")
                            .font(.headline)
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 50)
                    .background(Color(red: 0.16, green: 0.52, blue: 0.48))
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .buttonStyle(.plain)
                .padding(.top, 4)
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )
        }
    }

    private func savePersonalNotesToSQLite() {
        store.updateClassNoteTranscript(
            sessionID: session.id,
            germanTranscript: draftGermanTranscript,
            englishTranslation: draftEnglishNotes
        )
        withAnimation {
            showNotesSavedBanner = true
        }
    }

    private func appendTurnToPersonalNotes(_ turn: ParallelTranscriptPair) {
        let deExcerpt = "[\(turn.speakerGerman) #\(turn.turnNumber)]\n" + turn.germanParagraphs.joined(separator: "\n")
        let enExcerpt = "[\(turn.speakerEnglish) #\(turn.turnNumber)]\n" + turn.englishParagraphs.joined(separator: "\n")

        if draftGermanTranscript.isEmpty {
            draftGermanTranscript = deExcerpt
        } else {
            draftGermanTranscript += "\n\n" + deExcerpt
        }

        if draftEnglishNotes.isEmpty {
            draftEnglishNotes = enExcerpt
        } else {
            draftEnglishNotes += "\n\n" + enExcerpt
        }

        store.updateClassNoteTranscript(
            sessionID: session.id,
            germanTranscript: draftGermanTranscript,
            englishTranslation: draftEnglishNotes
        )
        triggerCopiedToast("Added Turn #\(turn.turnNumber) to your Notes tab & saved")
    }

    private func triggerCopiedToast(_ message: String) {
        withAnimation {
            copiedStatusToast = message
        }
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 2_200_000_000)
            if copiedStatusToast == message {
                withAnimation {
                    copiedStatusToast = nil
                }
            }
        }
    }

    // MARK: - Structured B2 Study Notes (Summary, Idioms, Kopf–Herz–Hände, 5 B2 Speaking Q&As — all Selectable)

    private var structuredStudyNotesView: some View {
        VStack(alignment: .leading, spacing: 18) {
            if let guide = session.listeningSection.studyGuide {
                // 1. English Summary of the Interview
                VStack(alignment: .leading, spacing: 10) {
                    Label(guide.summaryTitle, systemImage: "doc.text.magnifyingglass")
                        .font(.headline)
                        .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))

                    Text("Gundula Hiller explains that Germans can learn several positive things from other cultures:")
                        .font(.footnote.weight(.medium))
                        .textSelection(.enabled)

                    ForEach(guide.summaryPoints, id: \.self) { point in
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.caption)
                                .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                                .padding(.top, 2)
                            Text(point)
                                .font(.footnote)
                                .textSelection(.enabled)
                        }
                    }

                    Text(guide.summaryConclusion)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .textSelection(.enabled)
                        .padding(.top, 4)
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(Color(.secondarySystemGroupedBackground))
                )

                // 2. The Three Levels of Intercultural Competence (🧠 Kopf – ❤️ Herz – 🤝 Hände)
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Label("The 3 Levels of Intercultural Competence", systemImage: "sparkles")
                            .font(.headline)
                        Spacer()
                        Text("B2 Exam Key")
                            .font(.caption2.weight(.bold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.orange.opacity(0.16))
                            .foregroundStyle(.orange)
                            .clipShape(Capsule())
                    }

                    Text("Remember for your B2 exam: **Kopf – Herz – Hände**")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                        .textSelection(.enabled)

                    ForEach(guide.competenceLevels) { level in
                        HStack(alignment: .top, spacing: 12) {
                            Text(level.emoji)
                                .font(.largeTitle)
                                .frame(width: 44, height: 44)
                                .background(Color(.tertiarySystemGroupedBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                            VStack(alignment: .leading, spacing: 4) {
                                Text(level.symbolTitle)
                                    .font(.subheadline.bold())
                                    .textSelection(.enabled)
                                Text(level.descriptionEnglish)
                                    .font(.footnote)
                                    .foregroundStyle(.primary)
                                    .textSelection(.enabled)
                                Text(level.exampleEnglish)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .textSelection(.enabled)
                            }
                        }
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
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

                // 3. Important German Expressions & English Meanings
                VStack(alignment: .leading, spacing: 12) {
                    Label("Important German Expressions (Redewendungen)", systemImage: "quote.bubble.fill")
                        .font(.headline)
                        .foregroundStyle(SkillCategory.vocabulary.tintColor)

                    ForEach(guide.keyExpressions) { expr in
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(alignment: .top) {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(expr.germanExpression)
                                        .font(.subheadline.bold())
                                        .textSelection(.enabled)
                                    Text(expr.englishMeaning)
                                        .font(.footnote.weight(.medium))
                                        .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                                        .textSelection(.enabled)
                                }
                                Spacer()
                                Button {
                                    speechService.speakGerman(expr.germanExpression, id: expr.id)
                                } label: {
                                    Image(systemName: "speaker.wave.2.fill")
                                        .font(.caption)
                                        .padding(8)
                                        .background(SkillCategory.vocabulary.tintColor.opacity(0.14))
                                        .foregroundStyle(SkillCategory.vocabulary.tintColor)
                                        .clipShape(Circle())
                                        .contentShape(Circle())
                                }
                                .buttonStyle(.plain)
                            }

                            if let exDE = expr.exampleGerman, let exEN = expr.exampleEnglish {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("• „\(exDE)“")
                                        .font(.caption.weight(.medium))
                                        .textSelection(.enabled)
                                    Text("  \(exEN)")
                                        .font(.caption2)
                                        .foregroundStyle(.secondary)
                                        .textSelection(.enabled)
                                }
                                .padding(.top, 2)
                            }
                        }
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(Color(.tertiarySystemGroupedBackground))
                        )
                    }
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(Color(.secondarySystemGroupedBackground))
                )

                // 4. B2 Speaking Questions & Model Answers
                VStack(alignment: .leading, spacing: 12) {
                    Label("5 Possible B2 Speaking Questions & Model Answers", systemImage: "person.wave.2.fill")
                        .font(.headline)
                        .foregroundStyle(SkillCategory.grammar.tintColor)

                    ForEach(guide.speakingQuestions) { qa in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(alignment: .top) {
                                Text(qa.questionGerman)
                                    .font(.subheadline.bold())
                                    .textSelection(.enabled)
                                Spacer()
                                Button {
                                    speechService.speakGerman("\(qa.questionGerman) \(qa.answerGerman)", id: qa.id)
                                } label: {
                                    Image(systemName: "speaker.wave.2.circle.fill")
                                        .font(.title3)
                                        .foregroundStyle(SkillCategory.grammar.tintColor)
                                        .contentShape(Circle())
                                }
                                .buttonStyle(.plain)
                            }

                            Text(qa.answerGerman)
                                .font(.footnote.weight(.medium))
                                .foregroundStyle(.primary)
                                .textSelection(.enabled)

                            if let en = qa.answerEnglish {
                                Text("English: \(en)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .textSelection(.enabled)
                            }
                        }
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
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

    // MARK: - Listening Comprehension Check

    private var listeningCheckView: some View {
        let listening = session.listeningSection

        return VStack(alignment: .leading, spacing: 18) {
            if !listening.comprehensionQuestions.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    Label("Listening Comprehension Check", systemImage: "questionmark.circle.fill")
                        .font(.headline)

                    ForEach(Array(listening.comprehensionQuestions.enumerated()), id: \.element.id) { idx, q in
                        VStack(alignment: .leading, spacing: 8) {
                            Text("\(idx + 1). \(q.prompt)")
                                .font(.subheadline.weight(.semibold))
                                .textSelection(.enabled)

                            if let blank = q.sentenceWithBlank {
                                Text("„\(blank)“")
                                    .font(.footnote.italic())
                                    .textSelection(.enabled)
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
                                    .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                                }
                                .buttonStyle(.plain)
                            }

                            if listeningAnswers[q.id] != nil {
                                Text(q.explanation)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .textSelection(.enabled)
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
                    .textSelection(.enabled)
                Text(passage.titleEnglish)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .textSelection(.enabled)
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
                    if let speaker = paragraph.speaker {
                        Text(speaker)
                            .font(.caption.weight(.bold))
                            .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color(red: 0.16, green: 0.52, blue: 0.48).opacity(0.12))
                            .clipShape(Capsule())
                    }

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
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)

                        Spacer()

                        Button {
                            UIPasteboard.general.string = paragraph.germanText
                            triggerCopiedToast("Copied paragraph to clipboard")
                        } label: {
                            Image(systemName: "doc.on.doc")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .padding(6)
                                .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)

                        Button {
                            speechService.speakGerman(paragraph.germanText, id: paragraph.id)
                        } label: {
                            Image(systemName: "speaker.wave.2")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .padding(6)
                                .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                    }

                    if revealedParagraphIDs.contains(paragraph.id) {
                        Text(paragraph.englishTranslation)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .textSelection(.enabled)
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
                                .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                            }
                            .buttonStyle(.plain)
                        }

                        if readingAnswers[q.id] != nil {
                            Text(q.explanation)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .textSelection(.enabled)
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
                Text("Test your command of the idioms, grammar, and vocabulary from \(session.displayDateLabel).")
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
                        .textSelection(.enabled)

                    if let ctx = question.contextGerman {
                        Text(ctx)
                            .font(.footnote.weight(.medium))
                            .textSelection(.enabled)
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
                                .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                            }
                            .buttonStyle(.plain)
                        }

                        if let chosen = quizSelectedOptions[question.id],
                           let reason = question.optionExplanations[chosen] {
                            Text(reason)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .textSelection(.enabled)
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
                                        .contentShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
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
                                            .contentShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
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
                                            .contentShape(Capsule())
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
                                            .contentShape(Capsule())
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
                            .textSelection(.enabled)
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

    // MARK: - 4. VOCABULARY TOPIC (22 Class Vocabulary Cards + Save All to SRS)

    private var vocabularyTopicView: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Class Vocabulary (\(session.vocabularyItems.count) words)")
                        .font(.title3.bold())
                    Text("From 'Was wir von anderen Kulturen lernen können' · Nouns show article & plural; verbs show infinitive & principal parts.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Button {
                    for item in session.vocabularyItems {
                        if !store.isWordSaved(item.id) {
                            store.addCustomVocabularyWord(item, addToReviewList: true)
                        }
                    }
                } label: {
                    Label("Save All to SRS", systemImage: "bookmark.fill")
                        .font(.caption.weight(.bold))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(SkillCategory.vocabulary.tintColor)
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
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

                Section("Listening Audio & Initial Notes") {
                    TextField("Audio filename (e.g., 10_erkundungen_b2_4A.mp3)", text: $audioFileName)
                    TextField("Optional German notes (can also be added later in the Notes tab)", text: $initialTranscript, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Add Class Date Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                        .buttonStyle(.plain)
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
                                summaryNote: "Class audio note for \(formattedDisplayDate). Edit your notes in the Notes tab anytime.",
                                parallelTranscript: [],
                                studyGuide: nil,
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
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

#Preview("Class Notes Hub") {
    ClassNotesHubView(
        store: LearningStore(inMemoryDefaultsOnly: true),
        speechService: SpeechService()
    )
}

#Preview("Today's Class Note Detail (30 Nov 2026)") {
    NavigationStack {
        ClassNoteDateDetailView(
            sessionID: SampleContent.classNoteSessions[0].id,
            store: LearningStore(inMemoryDefaultsOnly: true),
            speechService: SpeechService()
        )
    }
}

#Preview("New Class Date Note Sheet") {
    CreateNewClassNoteDateSheet(
        store: LearningStore(inMemoryDefaultsOnly: true)
    )
}
