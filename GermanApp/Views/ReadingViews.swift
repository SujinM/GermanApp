//
//  ReadingViews.swift
//  GermanApp
//
//  Interactive B1–B2 reading section with articles, dialogues, and everyday stories.
//  Features:
//  - English translation hidden by default and shown on request (per paragraph or full text).
//  - Tap any German word to inspect its English meaning, article, plural form, verb forms, and example sentence.
//  - Comprehension questions after each text with immediate explanations.
//

import SwiftUI

struct ReadingHubView: View {
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService
    @State private var selectedLevelFilter: CEFRLevel? = nil

    private var filteredPassages: [ReadingPassage] {
        let base = store.visibleReadingPassages
        if let filter = selectedLevelFilter {
            return base.filter { $0.level == filter }
        }
        return base
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Intro Banner & Level Filter
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Tap any German word inside a text to see its English meaning, noun article & plural, and an example sentence. Translations stay hidden until you ask for them.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)

                        HStack(spacing: 8) {
                            FilterPillButton(
                                title: "All (\(store.visibleReadingPassages.count))",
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

                    // Passage Cards
                    ForEach(filteredPassages) { passage in
                        NavigationLink {
                            ReadingDetailView(
                                passage: passage,
                                store: store,
                                speechService: speechService
                            )
                        } label: {
                            ReadingPassageCard(
                                passage: passage,
                                isCompleted: store.completedReadingIDs.contains(passage.id),
                                highContrast: store.highContrastCards
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Reading · Lesen")
        }
    }
}

struct FilterPillButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    isSelected
                        ? Color(red: 0.16, green: 0.52, blue: 0.48)
                        : Color(.secondarySystemGroupedBackground)
                )
                .foregroundStyle(isSelected ? .white : .primary)
                .clipShape(Capsule())
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

private struct ReadingPassageCard: View {
    let passage: ReadingPassage
    let isCompleted: Bool
    let highContrast: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            SkillLevelBadgeRow(
                skill: .reading,
                level: passage.level,
                sourceStatus: passage.sourceStatus
            )

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(passage.format.rawValue) · \(passage.topic) · \(passage.estimatedMinutes) min")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.secondary)

                    Text(passage.titleGerman)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .multilineTextAlignment(.leading)

                    Text(passage.titleEnglish)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                }

                Spacer()

                if isCompleted {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title3)
                        .foregroundStyle(.green)
                        .accessibilityLabel("Completed")
                }
            }

            Text(passage.summaryEnglish)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)

            HStack {
                Label("\(passage.glossary.count)+ lookup words", systemImage: "hand.tap.fill")
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                Spacer()
                Label("\(passage.questions.count) questions", systemImage: "questionmark.bubble.fill")
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(.secondary)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(highContrast ? Color.primary.opacity(0.25) : Color.clear, lineWidth: 1)
        )
    }
}

// MARK: - Reading Detail View (Interactive Word Tap + On-Request Translation + Comprehension Quiz)

struct ReadingDetailView: View {
    let passage: ReadingPassage
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService

    @State private var revealedParagraphIDs: Set<String> = []
    @State private var showAllTranslations: Bool = false
    @State private var selectedGlossaryEntry: WordGlossaryEntry? = nil
    @State private var savedWordToast: String? = nil
    @State private var selectedAnswers: [String: Int] = [:]
    @State private var hasSubmittedQuestions: Bool = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header card
                VStack(alignment: .leading, spacing: 10) {
                    SkillLevelBadgeRow(
                        skill: .reading,
                        level: passage.level,
                        sourceStatus: passage.sourceStatus
                    )

                    Text(passage.titleGerman)
                        .font(.title2.bold())

                    Text(passage.titleEnglish)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    HStack(spacing: 12) {
                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                showAllTranslations.toggle()
                                if showAllTranslations {
                                    revealedParagraphIDs = Set(passage.paragraphs.map(\.id))
                                } else {
                                    revealedParagraphIDs.removeAll()
                                }
                            }
                        } label: {
                            Label(
                                showAllTranslations ? "Hide English Translations" : "Translate Full Text",
                                systemImage: showAllTranslations ? "eye.slash.fill" : "translate"
                            )
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(.tertiarySystemFill))
                            .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)

                        Button {
                            let fullGerman = passage.paragraphs.map(\.germanText).joined(separator: " ")
                            if speechService.isSpeaking && speechService.currentSpokenID == passage.id {
                                speechService.stop()
                            } else {
                                speechService.speakGerman(fullGerman, id: passage.id)
                            }
                        } label: {
                            Label(
                                speechService.isSpeaking && speechService.currentSpokenID == passage.id ? "Stop Audio" : "Listen Aloud",
                                systemImage: speechService.isSpeaking && speechService.currentSpokenID == passage.id ? "stop.fill" : "speaker.wave.2.fill"
                            )
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(red: 0.16, green: 0.52, blue: 0.48).opacity(0.15))
                            .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                            .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(Color(.secondarySystemGroupedBackground))
                )

                // Instruction Pill
                HStack(spacing: 8) {
                    Image(systemName: "hand.tap.fill")
                        .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                    Text("Tap any German word below to inspect its meaning, article, plural, and example sentence.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 6)

                // Paragraphs with Interactive Tappable Words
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

                        // Per-paragraph on-request English translation toggle
                        HStack {
                            Button {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    if revealedParagraphIDs.contains(paragraph.id) {
                                        revealedParagraphIDs.remove(paragraph.id)
                                    } else {
                                        revealedParagraphIDs.insert(paragraph.id)
                                    }
                                }
                            } label: {
                                Label(
                                    revealedParagraphIDs.contains(paragraph.id) ? "Hide English translation" : "Show English translation",
                                    systemImage: revealedParagraphIDs.contains(paragraph.id) ? "chevron.up" : "translate"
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
                                    .padding(6)
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel("Speak paragraph in German")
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

                // Tapped Word Popover Card (Inline & Sheet Ready)
                if let entry = selectedGlossaryEntry {
                    TappedWordInspectorCard(
                        entry: entry,
                        speechService: speechService,
                        onSaveToReview: {
                            let saved = store.saveGlossaryWordToReview(entry)
                            withAnimation {
                                savedWordToast = "Added „\(saved.germanTerm)“ to your Spaced Repetition list."
                            }
                        },
                        onClose: {
                            withAnimation {
                                selectedGlossaryEntry = nil
                            }
                        }
                    )
                }

                if let toast = savedWordToast {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                        Text(toast)
                            .font(.caption.weight(.medium))
                        Spacer()
                    }
                    .padding(12)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color.green.opacity(0.14))
                    )
                }

                // Comprehension Questions Section
                comprehensionQuestionsSection
            }
            .padding(16)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(passage.format.rawValue)
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            speechService.stop()
        }
    }

    // MARK: - Comprehension Questions

    private var comprehensionQuestionsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Label("Comprehension Check", systemImage: "checkmark.bubble.fill")
                    .font(.headline)
                Spacer()
                Text("\(passage.questions.count) questions")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            ForEach(Array(passage.questions.enumerated()), id: \.element.id) { index, question in
                VStack(alignment: .leading, spacing: 10) {
                    Text("\(index + 1). \(question.prompt)")
                        .font(.subheadline.weight(.semibold))

                    ForEach(Array(question.options.enumerated()), id: \.offset) { optIndex, optionText in
                        let isSelected = selectedAnswers[question.id] == optIndex
                        let isCorrect = question.correctIndex == optIndex

                        Button {
                            selectedAnswers[question.id] = optIndex
                        } label: {
                            HStack(alignment: .top, spacing: 10) {
                                Image(systemName: iconForOption(isSelected: isSelected, isCorrect: isCorrect))
                                    .foregroundStyle(colorForOption(isSelected: isSelected, isCorrect: isCorrect))

                                Text(optionText)
                                    .font(.footnote)
                                    .foregroundStyle(.primary)
                                    .multilineTextAlignment(.leading)

                                Spacer()
                            }
                            .padding(12)
                            .background(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(backgroundForOption(isSelected: isSelected, isCorrect: isCorrect))
                            )
                            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }

                    if hasSubmittedQuestions || selectedAnswers[question.id] != nil {
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "lightbulb.fill")
                                .font(.caption)
                                .foregroundStyle(.orange)
                            Text(question.explanation)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.top, 2)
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
                    hasSubmittedQuestions = true
                    store.markReadingCompleted(passage)
                }
            } label: {
                HStack {
                    Image(systemName: store.completedReadingIDs.contains(passage.id) ? "checkmark.seal.fill" : "checkmark.circle.fill")
                    Text(store.completedReadingIDs.contains(passage.id) ? "Reading Lesson Completed" : "Check Answers & Complete Reading")
                        .font(.subheadline.weight(.semibold))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(minHeight: 48)
                .background(Color(red: 0.16, green: 0.52, blue: 0.48))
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

    private func iconForOption(isSelected: Bool, isCorrect: Bool) -> String {
        guard isSelected else { return "circle" }
        return isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill"
    }

    private func colorForOption(isSelected: Bool, isCorrect: Bool) -> Color {
        guard isSelected else { return .secondary }
        return isCorrect ? .green : .red
    }

    private func backgroundForOption(isSelected: Bool, isCorrect: Bool) -> Color {
        guard isSelected else { return Color(.secondarySystemGroupedBackground) }
        return isCorrect ? Color.green.opacity(0.14) : Color.red.opacity(0.14)
    }
}

// MARK: - Interactive Word-Tap Flow Layout

struct TappableGermanParagraphView: View {
    let text: String
    let passage: ReadingPassage
    let fontScale: Double
    @Binding var selectedEntry: WordGlossaryEntry?

    private var tokens: [String] {
        text.components(separatedBy: .whitespaces).filter { !$0.isEmpty }
    }

    var body: some View {
        WrappingWordFlowLayout(spacing: 6, lineSpacing: 8) {
            ForEach(Array(tokens.enumerated()), id: \.offset) { _, token in
                let normalized = SampleContent.normalizeToken(token)
                let isGlossaryKeyword = passage.glossary[normalized] != nil
                let isCurrentlySelected = selectedEntry?.normalizedKey == normalized

                Button {
                    withAnimation(.spring(response: 0.25)) {
                        selectedEntry = SampleContent.lookupWord(token, in: passage)
                    }
                } label: {
                    Text(token)
                        .font(.system(size: 17 * fontScale, weight: isGlossaryKeyword ? .medium : .regular))
                        .foregroundStyle(.primary)
                        .padding(.horizontal, 4)
                        .padding(.vertical, 2)
                        .background(
                            RoundedRectangle(cornerRadius: 6, style: .continuous)
                                .fill(
                                    isCurrentlySelected
                                        ? Color(red: 0.16, green: 0.52, blue: 0.48).opacity(0.25)
                                        : (isGlossaryKeyword ? Color(red: 0.16, green: 0.52, blue: 0.48).opacity(0.09) : Color.clear)
                                )
                        )
                        .overlay(alignment: .bottom) {
                            if isGlossaryKeyword {
                                Rectangle()
                                    .fill(Color(red: 0.16, green: 0.52, blue: 0.48).opacity(0.55))
                                    .frame(height: 1.5)
                                    .padding(.horizontal, 4)
                            }
                        }
                }
                .buttonStyle(.plain)
            }
        }
    }
}

/// Custom Layout that wraps words cleanly across lines on iPhone 16 Pro screens.
struct WrappingWordFlowLayout: Layout {
    var spacing: CGFloat = 6
    var lineSpacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? 350
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if currentX + size.width > maxWidth && currentX > 0 {
                currentX = 0
                currentY += rowHeight + lineSpacing
                rowHeight = 0
            }
            rowHeight = max(rowHeight, size.height)
            currentX += size.width + spacing
        }

        return CGSize(width: maxWidth, height: currentY + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var currentX = bounds.minX
        var currentY = bounds.minY
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if currentX + size.width > bounds.maxX && currentX > bounds.minX {
                currentX = bounds.minX
                currentY += rowHeight + lineSpacing
                rowHeight = 0
            }
            subview.place(
                at: CGPoint(x: currentX, y: currentY),
                proposal: ProposedViewSize(size)
            )
            rowHeight = max(rowHeight, size.height)
            currentX += size.width + spacing
        }
    }
}

// MARK: - Tapped Word Inspector Card (Shows English meaning, Article, Plural, Verb Forms & Example)

struct TappedWordInspectorCard: View {
    let entry: WordGlossaryEntry
    @ObservedObject var speechService: SpeechService
    let onSaveToReview: () -> Void
    let onClose: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text(entry.lemma)
                            .font(.title3.bold())
                        Text(entry.partOfSpeech)
                            .font(.caption2.weight(.semibold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color(red: 0.16, green: 0.52, blue: 0.48).opacity(0.16))
                            .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                            .clipShape(Capsule())
                    }

                    Text(entry.englishMeaning)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.primary)
                }

                Spacer()

                Button {
                    speechService.speakGerman(entry.lemma, id: "word-\(entry.normalizedKey)")
                } label: {
                    Image(systemName: "speaker.wave.2.fill")
                        .font(.subheadline)
                        .padding(10)
                        .background(Color(red: 0.16, green: 0.52, blue: 0.48).opacity(0.15))
                        .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Pronounce word")

                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                        .padding(4)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Close word details")
            }

            // Noun Article & Plural OR Verb Common Forms
            if entry.article != nil || entry.pluralForm != nil || entry.verbForms != nil {
                HStack(spacing: 12) {
                    if let article = entry.article {
                        Label("Article: **\(article)**", systemImage: "tag.fill")
                            .font(.caption)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color(.tertiarySystemFill))
                            .clipShape(Capsule())
                    }
                    if let plural = entry.pluralForm {
                        Label("Plural: **\(plural)**", systemImage: "square.stack.fill")
                            .font(.caption)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color(.tertiarySystemFill))
                            .clipShape(Capsule())
                    }
                    if let verbForms = entry.verbForms {
                        Label(verbForms, systemImage: "arrow.triangle.2.circlepath")
                            .font(.caption)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color(.tertiarySystemFill))
                            .clipShape(Capsule())
                    }
                }
            }

            // Example Sentence
            VStack(alignment: .leading, spacing: 4) {
                Text("Example:")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(.secondary)
                Text("„\(entry.exampleGerman)“")
                    .font(.footnote.weight(.medium))
                Text(entry.exampleEnglish)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(Color(.tertiarySystemGroupedBackground))
            )

            Button(action: onSaveToReview) {
                Label("Add to Personal Review List (Spaced Repetition)", systemImage: "plus.circle.fill")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color(red: 0.16, green: 0.52, blue: 0.48), lineWidth: 1.5)
        )
    }
}

#Preview("Reading Hub") {
    ReadingHubView(
        store: LearningStore(inMemoryDefaultsOnly: true),
        speechService: SpeechService()
    )
}

#Preview("Reading Detail View") {
    NavigationStack {
        ReadingDetailView(
            passage: SampleContent.readingPassages[0],
            store: LearningStore(inMemoryDefaultsOnly: true),
            speechService: SpeechService()
        )
    }
}
