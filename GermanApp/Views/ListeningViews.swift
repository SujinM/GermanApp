//
//  ListeningViews.swift
//  GermanApp
//
//  Listening module for B1–B2 learners with short German audio clips, conversations,
//  and station announcements.
//  Features:
//  - Adjustable playback speed (0.75x, 1.0x, 1.15x, 1.25x) via on-device iOS German synthesis.
//  - Interactive German transcript with optional on-request English translations.
//  - Listening questions including main-idea choice and filling in a missing word.
//

import SwiftUI

struct ListeningHubView: View {
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService
    @State private var selectedLevelFilter: CEFRLevel? = nil

    private var filteredTracks: [ListeningTrack] {
        let base = store.visibleListeningTracks
        if let filter = selectedLevelFilter {
            return base.filter { $0.level == filter }
        }
        return base
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Practice real-world German listening with announcements, phone conversations, and workplace discussions. Adjust playback speed, follow the German transcript, and reveal English translations only when needed.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)

                        HStack(spacing: 8) {
                            FilterPillButton(
                                title: "All (\(store.visibleListeningTracks.count))",
                                isSelected: selectedLevelFilter == nil
                            ) {
                                selectedLevelFilter = nil
                            }

                            ForEach(CEFRLevel.allCases) { level in
                                FilterPillButton(
                                    title: level.rawValue,
                                    isSelected: selectedLevelFilter == level
                                ) {
                                    selectedLevelFilter = level
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 4)

                    ForEach(filteredTracks) { track in
                        NavigationLink {
                            ListeningDetailView(
                                track: track,
                                store: store,
                                speechService: speechService
                            )
                        } label: {
                            ListeningTrackCard(
                                track: track,
                                isCompleted: store.completedListeningIDs.contains(track.id)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Listening · Hören")
        }
    }
}

private struct ListeningTrackCard: View {
    let track: ListeningTrack
    let isCompleted: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            SkillLevelBadgeRow(
                skill: .listening,
                level: track.level,
                sourceStatus: track.sourceStatus
            )

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(track.format.rawValue) · \(track.durationLabel) · \(track.estimatedMinutes) min")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.secondary)

                    Text(track.titleGerman)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .multilineTextAlignment(.leading)

                    Text(track.titleEnglish)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                }

                Spacer()

                if isCompleted {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title3)
                        .foregroundStyle(.green)
                } else {
                    Image(systemName: "play.circle.fill")
                        .font(.title2)
                        .foregroundStyle(SkillCategory.listening.tintColor)
                }
            }

            Text(track.situationContext)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)

            HStack {
                Label("\(track.segments.count) transcript segments", systemImage: "Waveform")
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(SkillCategory.listening.tintColor)
                Spacer()
                Label("\(track.questions.count) listening questions", systemImage: "checkmark.bubble")
                    .font(.caption2)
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

// MARK: - Listening Detail View (Audio Player + Adjustable Speed + Transcript + Questions)

struct ListeningDetailView: View {
    let track: ListeningTrack
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService

    @State private var showGermanTranscript: Bool = true
    @State private var showEnglishTranslation: Bool = false
    @State private var selectedAnswers: [String: String] = [:]
    @State private var hasCheckedAnswers: Bool = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Player & Speed Control Card
                audioPlayerCard

                // Transcript Section
                transcriptSection

                // Listening Comprehension Questions (Main Idea & Missing Word)
                listeningQuestionsSection
            }
            .padding(16)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(track.format.rawValue)
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            speechService.stop()
        }
    }

    // MARK: - Audio Player Card

    private var audioPlayerCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            SkillLevelBadgeRow(
                skill: .listening,
                level: track.level,
                sourceStatus: track.sourceStatus
            )

            Text(track.titleGerman)
                .font(.title3.bold())

            Text(track.situationContext)
                .font(.footnote)
                .foregroundStyle(.secondary)

            // Play / Stop + Speed Selector
            HStack(spacing: 12) {
                Button {
                    if speechService.isSpeaking {
                        speechService.stop()
                    } else {
                        speechService.playListeningTrack(track)
                    }
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: speechService.isSpeaking ? "stop.fill" : "play.fill")
                        Text(speechService.isSpeaking ? "Stop Audio" : "Play Full Audio")
                            .font(.subheadline.weight(.bold))
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 12)
                    .background(SkillCategory.listening.tintColor)
                    .clipShape(Capsule())
                }
                .buttonStyle(.plain)

                Spacer()

                // Speed Picker
                Menu {
                    ForEach(speechService.availableSpeeds, id: \.self) { speed in
                        Button {
                            speechService.playbackSpeedMultiplier = speed
                            if speechService.isSpeaking {
                                speechService.playListeningTrack(track)
                            }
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
                    HStack(spacing: 5) {
                        Image(systemName: "gauge.with.dots.needle.50percent")
                        Text(String(format: "%.2g× Speed", speechService.playbackSpeedMultiplier))
                            .font(.caption.weight(.bold))
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(Color(.tertiarySystemFill))
                    .foregroundStyle(.primary)
                    .clipShape(Capsule())
                }
                .accessibilityLabel("Adjust playback speed")
            }

            HStack(spacing: 6) {
                Image(systemName: "waveform.badge.mic")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                Text("Audio uses on-device iOS German (`de-DE`) speech synthesis so all clips work offline at any speed.")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
    }

    // MARK: - Transcript Section

    private var transcriptSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Transcript")
                    .font(.headline)
                Spacer()

                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showGermanTranscript.toggle()
                    }
                } label: {
                    Text(showGermanTranscript ? "Hide German" : "Show German")
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color(.tertiarySystemFill))
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)

                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showEnglishTranslation.toggle()
                    }
                } label: {
                    Label(
                        showEnglishTranslation ? "Hide English" : "English Translation",
                        systemImage: "translate"
                    )
                    .font(.caption.weight(.semibold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(SkillCategory.listening.tintColor.opacity(0.14))
                    .foregroundStyle(SkillCategory.listening.tintColor)
                    .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }

            if showGermanTranscript {
                ForEach(track.segments) { segment in
                    let isCurrentlyPlaying = speechService.currentSpokenID == segment.id

                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            if let speaker = segment.speaker {
                                Text(speaker)
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(SkillCategory.listening.tintColor)
                            }
                            Text(segment.timestampLabel)
                                .font(.caption2.monospacedDigit())
                                .foregroundStyle(.secondary)

                            Spacer()

                            Button {
                                speechService.speakGerman(segment.germanText, id: segment.id)
                            } label: {
                                Label(isCurrentlyPlaying ? "Playing" : "Play line", systemImage: isCurrentlyPlaying ? "waveform" : "play.circle")
                                    .font(.caption2.weight(.semibold))
                                    .foregroundStyle(SkillCategory.listening.tintColor)
                            }
                            .buttonStyle(.plain)
                        }

                        Text(segment.germanText)
                            .font(.system(size: 16 * store.comfortableReadingFontScale))
                            .foregroundStyle(.primary)
                            .textSelection(.enabled)

                        if showEnglishTranslation {
                            Text(segment.englishTranslation)
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                                .textSelection(.enabled)
                                .padding(.top, 2)
                        }
                    }
                    .padding(14)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(Color(.secondarySystemGroupedBackground))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(isCurrentlyPlaying ? SkillCategory.listening.tintColor : Color.clear, lineWidth: 1.5)
                    )
                }
            } else {
                Text("German transcript is hidden so you can focus purely on listening comprehension. Tap 'Show German' anytime to verify.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(Color(.secondarySystemGroupedBackground))
                    )
            }
        }
    }

    // MARK: - Listening Questions (Main Idea & Missing Word)

    private var listeningQuestionsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Label("Listening Questions", systemImage: "headphones.circle.fill")
                    .font(.headline)
                Spacer()
            }

            ForEach(Array(track.questions.enumerated()), id: \.element.id) { index, question in
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("\(index + 1). \(question.kind.rawValue)")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(SkillCategory.listening.tintColor)
                        Spacer()
                    }

                    Text(question.prompt)
                        .font(.subheadline.weight(.semibold))

                    if let blankSentence = question.sentenceWithBlank {
                        Text("„\(blankSentence)“")
                            .font(.subheadline.italic())
                            .padding(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(Color(.secondarySystemGroupedBackground))
                            )
                    }

                    ForEach(question.options, id: \.self) { option in
                        let isSelected = selectedAnswers[question.id] == option
                        let isCorrect = option == question.correctAnswer

                        Button {
                            selectedAnswers[question.id] = option
                        } label: {
                            HStack(spacing: 10) {
                                Image(systemName: isSelected ? (isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill") : "circle")
                                    .foregroundStyle(isSelected ? (isCorrect ? .green : .red) : .secondary)

                                Text(option)
                                    .font(.footnote.weight(isSelected ? .semibold : .regular))
                                    .foregroundStyle(.primary)
                                    .multilineTextAlignment(.leading)

                                Spacer()
                            }
                            .padding(12)
                            .background(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(isSelected ? (isCorrect ? Color.green.opacity(0.14) : Color.red.opacity(0.14)) : Color(.secondarySystemGroupedBackground))
                            )
                            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }

                    if hasCheckedAnswers || selectedAnswers[question.id] != nil {
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "info.circle.fill")
                                .font(.caption)
                                .foregroundStyle(SkillCategory.listening.tintColor)
                            Text(question.explanation)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .padding(14)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color(.tertiarySystemGroupedBackground))
                )
            }

            Button {
                withAnimation {
                    hasCheckedAnswers = true
                    store.markListeningCompleted(track)
                }
            } label: {
                HStack {
                    Image(systemName: store.completedListeningIDs.contains(track.id) ? "checkmark.seal.fill" : "checkmark.circle.fill")
                    Text(store.completedListeningIDs.contains(track.id) ? "Listening Lesson Completed" : "Check Answers & Complete Listening")
                        .font(.subheadline.weight(.semibold))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(minHeight: 48)
                .background(SkillCategory.listening.tintColor)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
    }
}

#Preview("Listening Hub") {
    ListeningHubView(
        store: LearningStore(inMemoryDefaultsOnly: true),
        speechService: SpeechService()
    )
}

#Preview("Listening Detail View") {
    NavigationStack {
        ListeningDetailView(
            track: SampleContent.listeningTracks[0],
            store: LearningStore(inMemoryDefaultsOnly: true),
            speechService: SpeechService()
        )
    }
}
