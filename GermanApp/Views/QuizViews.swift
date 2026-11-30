//
//  QuizViews.swift
//  GermanApp
//
//  Quizzes and Mini-Tests module for B1–B2 learners.
//  Features:
//  - Quick quizzes on vocabulary, grammar, reading, and listening.
//  - Varied question types: Multiple Choice, Matching Pairs, Fill-in-the-Blank, and Sentence Ordering.
//  - Clear explanations for every answer, including why incorrect choices are wrong.
//  - Short Weekly Progress Test that diagnoses which skills need more practice.
//

import SwiftUI

struct QuizHubView: View {
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService
    @State private var activeQuizDeck: QuizDeck? = nil

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Featured Weekly Progress Test Card
                    if let weeklyTest = SampleContent.quizDecks.first(where: { $0.isWeeklyProgressTest }) {
                        weeklyProgressBanner(deck: weeklyTest)
                    }

                    // Skill Diagnostic Snapshot (Shows which skills need more practice)
                    skillDiagnosticCard

                    // Quick Quizzes by Skill & Level
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Focused Skill Quizzes")
                            .font(.headline)

                        ForEach(SampleContent.quizDecks.filter { !$0.isWeeklyProgressTest }) { deck in
                            Button {
                                activeQuizDeck = deck
                            } label: {
                                QuizDeckRowCard(deck: deck)
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    // Recent Quiz History
                    if !store.quizAttempts.isEmpty {
                        recentAttemptsSection
                    }
                }
                .padding(16)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Quizzes & Tests")
            .sheet(item: $activeQuizDeck) { deck in
                ActiveQuizSessionView(
                    deck: deck,
                    store: store,
                    speechService: speechService
                )
            }
        }
    }

    private func weeklyProgressBanner(deck: QuizDeck) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Label("WEEKLY PROGRESS TEST", systemImage: "chart.bar.doc.horizontal.fill")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.white.opacity(0.22))
                    .foregroundStyle(.white)
                    .clipShape(Capsule())

                Spacer()

                Text("B1–B2 · \(deck.estimatedMinutes) min")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.9))
            }

            Text(deck.title)
                .font(.title3.bold())
                .foregroundStyle(.white)

            Text(deck.subtitle)
                .font(.footnote)
                .foregroundStyle(.white.opacity(0.9))

            Button {
                activeQuizDeck = deck
            } label: {
                HStack {
                    Text("Start Weekly Progress Check")
                        .font(.subheadline.weight(.bold))
                    Spacer()
                    Image(systemName: "arrow.right.circle.fill")
                        .font(.title3)
                }
                .foregroundStyle(Color(red: 0.35, green: 0.25, blue: 0.58))
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .buttonStyle(.plain)
        }
        .padding(18)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.42, green: 0.27, blue: 0.64),
                    Color(red: 0.22, green: 0.38, blue: 0.66)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    private var skillDiagnosticCard: some View {
        let rankedSkills = store.skillsNeedingPractice
        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("Which Skills Need More Practice", systemImage: "scope")
                    .font(.subheadline.weight(.bold))
                Spacer()
            }

            if let primaryFocus = rankedSkills.first, let secondaryFocus = rankedSkills.dropFirst().first {
                Text("Based on your completed lessons and quiz breakdown, prioritize **\(primaryFocus.rawValue)** (\(Int((store.masteryScore(for: primaryFocus) * 100).rounded()))%) and **\(secondaryFocus.rawValue)** (\(Int((store.masteryScore(for: secondaryFocus) * 100).rounded()))%) next.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            HStack(spacing: 10) {
                ForEach(SkillCategory.allCases) { skill in
                    let pct = Int((store.masteryScore(for: skill) * 100).rounded())
                    VStack(spacing: 4) {
                        Image(systemName: skill.iconName)
                            .font(.subheadline)
                            .foregroundStyle(skill.tintColor)
                        Text(skill.rawValue)
                            .font(.caption2.weight(.medium))
                            .lineLimit(1)
                        Text("\(pct)%")
                            .font(.caption.bold())
                            .foregroundStyle(pct < 55 ? .orange : .primary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color(.tertiarySystemGroupedBackground))
                    )
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
    }

    private var recentAttemptsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Recent Quiz Results")
                .font(.headline)

            ForEach(store.quizAttempts.prefix(5)) { attempt in
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(attempt.quizTitle)
                            .font(.subheadline.weight(.semibold))
                        Text(attempt.date, style: .date)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text("\(attempt.score)/\(attempt.totalQuestions) (\(attempt.percentage)%)")
                        .font(.subheadline.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background((attempt.percentage >= 75 ? Color.green : Color.orange).opacity(0.15))
                        .foregroundStyle(attempt.percentage >= 75 ? .green : .orange)
                        .clipShape(Capsule())
                }
                .padding(14)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color(.secondarySystemGroupedBackground))
                )
            }
        }
    }
}

private struct QuizDeckRowCard: View {
    let deck: QuizDeck

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            SkillLevelBadgeRow(
                skill: deck.primarySkill,
                level: deck.level,
                sourceStatus: .bundledOffline
            )

            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(deck.title)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Text(deck.subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                }
                Spacer()
                Image(systemName: "play.circle.fill")
                    .font(.title2)
                    .foregroundStyle(deck.primarySkill.tintColor)
            }

            HStack(spacing: 12) {
                Label("\(deck.questions.count) varied questions", systemImage: "list.bullet.rectangle.portrait")
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(.secondary)
                Label("\(deck.estimatedMinutes) min", systemImage: "clock")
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

// MARK: - Interactive Quiz Runner (Multiple Choice, Fill-in-Blank, Matching, Sentence Ordering)

struct ActiveQuizSessionView: View {
    let deck: QuizDeck
    @ObservedObject var store: LearningStore
    @ObservedObject var speechService: SpeechService
    @Environment(\.dismiss) private var dismiss

    @State private var currentIndex: Int = 0
    @State private var hasVerifiedCurrentQuestion: Bool = false
    @State private var isCurrentCorrect: Bool = false

    // State for MC / Fill-in-Blank
    @State private var selectedOption: String? = nil

    // State for Sentence Ordering
    @State private var orderedTokens: [String] = []
    @State private var remainingTokens: [String] = []

    // State for Matching Pairs
    @State private var selectedGermanForMatch: String? = nil
    @State private var matchedEnglishByGerman: [String: String] = [:]
    @State private var shuffledEnglishOptions: [String] = []

    // Scoring & Skill Diagnostic Tracking
    @State private var correctCount: Int = 0
    @State private var skillCorrectCounts: [SkillCategory: Int] = [:]
    @State private var skillTotalCounts: [SkillCategory: Int] = [:]
    @State private var isQuizFinished: Bool = false

    private var currentQuestion: QuizQuestion {
        deck.questions[min(currentIndex, max(0, deck.questions.count - 1))]
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    if isQuizFinished {
                        quizSummaryReportView
                    } else {
                        questionProgressHeader
                        questionCardView
                        if hasVerifiedCurrentQuestion {
                            detailedExplanationCard
                        }
                        actionButtonRow
                    }
                }
                .padding(16)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle(deck.title)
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
                prepareQuestionState()
            }
        }
    }

    // MARK: - Header

    private var questionProgressHeader: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Question \(currentIndex + 1) of \(deck.questions.count)")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.secondary)
                Spacer()
                Text(currentQuestion.type.rawValue)
                    .font(.caption2.weight(.bold))
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(currentQuestion.skill.tintColor.opacity(0.15))
                    .foregroundStyle(currentQuestion.skill.tintColor)
                    .clipShape(Capsule())
            }

            ProgressView(value: Double(currentIndex + 1), total: Double(max(1, deck.questions.count)))
                .tint(currentQuestion.skill.tintColor)
        }
    }

    // MARK: - Question Content Card

    private var questionCardView: some View {
        VStack(alignment: .leading, spacing: 16) {
            SkillLevelBadgeRow(
                skill: currentQuestion.skill,
                level: currentQuestion.level,
                sourceStatus: .bundledOffline
            )

            Text(currentQuestion.prompt)
                .font(.headline)

            if let context = currentQuestion.contextGerman {
                HStack(alignment: .top) {
                    Text(context)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.primary)
                    Spacer()
                    if !context.hasPrefix("English:") {
                        Button {
                            speechService.speakGerman(context.replacingOccurrences(of: "______", with: "…"), id: currentQuestion.id)
                        } label: {
                            Image(systemName: "speaker.wave.2.fill")
                                .font(.caption)
                                .padding(8)
                                .background(currentQuestion.skill.tintColor.opacity(0.15))
                                .foregroundStyle(currentQuestion.skill.tintColor)
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Color(.tertiarySystemGroupedBackground))
                )
            }

            // Render specific interactive UI based on question type
            switch currentQuestion.type {
            case .multipleChoice, .fillInBlank:
                multipleChoiceOrBlankView
            case .sentenceOrdering:
                sentenceOrderingView
            case .matching:
                matchingPairsView
            }
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
    }

    // MARK: - 1 & 2. Multiple Choice & Fill in the Blank

    private var multipleChoiceOrBlankView: some View {
        VStack(spacing: 10) {
            ForEach(currentQuestion.options, id: \.self) { option in
                let isSelected = selectedOption == option
                let isRightOption = option == currentQuestion.correctOption

                Button {
                    guard !hasVerifiedCurrentQuestion else { return }
                    selectedOption = option
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: optionIcon(isSelected: isSelected, isRightOption: isRightOption))
                            .foregroundStyle(optionColor(isSelected: isSelected, isRightOption: isRightOption))

                        Text(option)
                            .font(.subheadline.weight(isSelected ? .semibold : .regular))
                            .foregroundStyle(.primary)
                            .multilineTextAlignment(.leading)

                        Spacer()
                    }
                    .padding(14)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(optionBackground(isSelected: isSelected, isRightOption: isRightOption))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(isSelected ? optionColor(isSelected: isSelected, isRightOption: isRightOption) : Color.clear, lineWidth: 1.5)
                    )
                    .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func optionIcon(isSelected: Bool, isRightOption: Bool) -> String {
        if !hasVerifiedCurrentQuestion {
            return isSelected ? "largecircle.fill.circle" : "circle"
        }
        if isRightOption { return "checkmark.circle.fill" }
        if isSelected && !isRightOption { return "xmark.circle.fill" }
        return "circle"
    }

    private func optionColor(isSelected: Bool, isRightOption: Bool) -> Color {
        if !hasVerifiedCurrentQuestion {
            return isSelected ? currentQuestion.skill.tintColor : .secondary
        }
        if isRightOption { return .green }
        if isSelected && !isRightOption { return .red }
        return .secondary
    }

    private func optionBackground(isSelected: Bool, isRightOption: Bool) -> Color {
        if !hasVerifiedCurrentQuestion {
            return isSelected ? currentQuestion.skill.tintColor.opacity(0.12) : Color(.tertiarySystemGroupedBackground)
        }
        if isRightOption { return Color.green.opacity(0.14) }
        if isSelected && !isRightOption { return Color.red.opacity(0.14) }
        return Color(.tertiarySystemGroupedBackground)
    }

    // MARK: - 3. Sentence Ordering View

    private var sentenceOrderingView: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Your Constructed German Sentence (tap a word to remove):")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            // Target Drop Zone
            VStack(alignment: .leading) {
                if orderedTokens.isEmpty {
                    Text("Tap words from the bank below in the right order…")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .padding(12)
                } else {
                    WrappingWordFlowLayout(spacing: 8, lineSpacing: 8) {
                        ForEach(Array(orderedTokens.enumerated()), id: \.offset) { index, token in
                            Button {
                                guard !hasVerifiedCurrentQuestion else { return }
                                let removed = orderedTokens.remove(at: index)
                                remainingTokens.append(removed)
                            } label: {
                                Text(token)
                                    .font(.subheadline.weight(.semibold))
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(currentQuestion.skill.tintColor.opacity(0.18))
                                    .foregroundStyle(currentQuestion.skill.tintColor)
                                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(10)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 58, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(Color(.tertiarySystemGroupedBackground))
            )

            // Available Word Bank
            Text("Word Bank:")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            WrappingWordFlowLayout(spacing: 8, lineSpacing: 8) {
                ForEach(Array(remainingTokens.enumerated()), id: \.offset) { index, token in
                    Button {
                        guard !hasVerifiedCurrentQuestion else { return }
                        let picked = remainingTokens.remove(at: index)
                        orderedTokens.append(picked)
                    } label: {
                        Text(token)
                            .font(.subheadline.weight(.medium))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(.tertiarySystemFill))
                            .foregroundStyle(.primary)
                            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    // MARK: - 4. Matching Pairs View

    private var matchingPairsView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("1. Tap a German term on the left, then tap its matching English meaning on the right.")
                .font(.caption)
                .foregroundStyle(.secondary)

            HStack(alignment: .top, spacing: 12) {
                // Left column: German terms
                VStack(spacing: 10) {
                    ForEach(currentQuestion.matchingPairs) { pair in
                        let isSelected = selectedGermanForMatch == pair.german
                        let assignedEnglish = matchedEnglishByGerman[pair.german]

                        Button {
                            guard !hasVerifiedCurrentQuestion else { return }
                            selectedGermanForMatch = pair.german
                        } label: {
                            VStack(alignment: .leading, spacing: 3) {
                                Text(pair.german)
                                    .font(.footnote.weight(.bold))
                                    .foregroundStyle(.primary)
                                if let assigned = assignedEnglish {
                                    Text("→ \(assigned)")
                                        .font(.caption2.weight(.semibold))
                                        .foregroundStyle(currentQuestion.skill.tintColor)
                                }
                            }
                            .padding(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(isSelected ? currentQuestion.skill.tintColor.opacity(0.18) : Color(.tertiarySystemGroupedBackground))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .stroke(isSelected ? currentQuestion.skill.tintColor : Color.clear, lineWidth: 1.5)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .frame(maxWidth: .infinity)

                // Right column: Shuffled English meanings
                VStack(spacing: 10) {
                    ForEach(shuffledEnglishOptions, id: \.self) { english in
                        let isAlreadyAssigned = matchedEnglishByGerman.values.contains(english)

                        Button {
                            guard !hasVerifiedCurrentQuestion, let german = selectedGermanForMatch else { return }
                            matchedEnglishByGerman[german] = english
                            selectedGermanForMatch = nil
                        } label: {
                            Text(english)
                                .font(.footnote.weight(isAlreadyAssigned ? .semibold : .regular))
                                .foregroundStyle(isAlreadyAssigned ? currentQuestion.skill.tintColor : .primary)
                                .padding(10)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(
                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        .fill(isAlreadyAssigned ? currentQuestion.skill.tintColor.opacity(0.12) : Color(.tertiarySystemGroupedBackground))
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
    }

    // MARK: - Detailed Explanation Card (Why Correct & Why Distractors Are Wrong)

    private var detailedExplanationCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: isCurrentCorrect ? "checkmark.seal.fill" : "exclamationmark.triangle.fill")
                    .font(.title3)
                    .foregroundStyle(isCurrentCorrect ? .green : .orange)

                VStack(alignment: .leading, spacing: 2) {
                    Text(isCurrentCorrect ? "Correct!" : "Let's review how this works")
                        .font(.subheadline.bold())
                    Text(currentQuestion.grammarRuleTag)
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }

            // Specific explanation for the user's selected option (if wrong) and the correct option
            if currentQuestion.type == .multipleChoice || currentQuestion.type == .fillInBlank {
                if let chosen = selectedOption,
                   let chosenReason = currentQuestion.optionExplanations[chosen] {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Your selection („\(chosen)“):")
                            .font(.caption.weight(.bold))
                        Text(chosenReason)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill((isCurrentCorrect ? Color.green : Color.orange).opacity(0.12))
                    )
                }

                // Also show why the other options are right/wrong so the learner understands every choice
                DisclosureGroup("See why all options are right or wrong") {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(currentQuestion.options, id: \.self) { opt in
                            if let reason = currentQuestion.optionExplanations[opt] {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("• \(opt)")
                                        .font(.caption.weight(.bold))
                                        .foregroundStyle(opt == currentQuestion.correctOption ? .green : .primary)
                                    Text(reason)
                                        .font(.caption2)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                    .padding(.top, 6)
                }
                .font(.caption.weight(.semibold))
            } else if currentQuestion.type == .sentenceOrdering {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Correct German word order:")
                        .font(.caption.weight(.bold))
                    Text("„\(currentQuestion.correctOrderedSentence)“")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.green)
                }
            } else if currentQuestion.type == .matching {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Correct Pairs:")
                        .font(.caption.weight(.bold))
                    ForEach(currentQuestion.matchingPairs) { pair in
                        Text("• **\(pair.german)** = \(pair.english)")
                            .font(.caption)
                    }
                }
            }

            Text(currentQuestion.generalExplanation)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(isCurrentCorrect ? Color.green : Color.orange, lineWidth: 1.5)
        )
    }

    // MARK: - Action Button Row

    private var actionButtonRow: some View {
        Button {
            if !hasVerifiedCurrentQuestion {
                verifyCurrentAnswer()
            } else {
                advanceToNextOrFinish()
            }
        } label: {
            Text(hasVerifiedCurrentQuestion ? (currentIndex + 1 < deck.questions.count ? "Next Question" : "See Progress Report") : "Check Answer")
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(minHeight: 52)
                .background(canCheckCurrentAnswer ? currentQuestion.skill.tintColor : Color.gray.opacity(0.45))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!canCheckCurrentAnswer && !hasVerifiedCurrentQuestion)
    }

    private var canCheckCurrentAnswer: Bool {
        switch currentQuestion.type {
        case .multipleChoice, .fillInBlank:
            return selectedOption != nil
        case .sentenceOrdering:
            return remainingTokens.isEmpty && !orderedTokens.isEmpty
        case .matching:
            return matchedEnglishByGerman.count == currentQuestion.matchingPairs.count
        }
    }

    private func prepareQuestionState() {
        hasVerifiedCurrentQuestion = false
        isCurrentCorrect = false
        selectedOption = nil
        orderedTokens = []
        remainingTokens = currentQuestion.scrambledTokens.shuffled()
        // Ensure shuffled order isn't accidentally already identical
        if remainingTokens.joined(separator: " ") == currentQuestion.correctOrderedSentence && remainingTokens.count > 1 {
            remainingTokens.reverse()
        }
        selectedGermanForMatch = nil
        matchedEnglishByGerman = [:]
        shuffledEnglishOptions = currentQuestion.matchingPairs.map(\.english).shuffled()
    }

    private func verifyCurrentAnswer() {
        let q = currentQuestion
        var correct = false

        switch q.type {
        case .multipleChoice, .fillInBlank:
            correct = (selectedOption == q.correctOption)
        case .sentenceOrdering:
            let built = orderedTokens.joined(separator: " ")
            correct = (built == q.correctOrderedSentence)
        case .matching:
            correct = q.matchingPairs.allSatisfy { matchedEnglishByGerman[$0.german] == $0.english }
        }

        isCurrentCorrect = correct
        if correct {
            correctCount += 1
            skillCorrectCounts[q.skill, default: 0] += 1
        }
        skillTotalCounts[q.skill, default: 0] += 1

        withAnimation(.spring(response: 0.28)) {
            hasVerifiedCurrentQuestion = true
        }
    }

    private func advanceToNextOrFinish() {
        if currentIndex + 1 < deck.questions.count {
            currentIndex += 1
            prepareQuestionState()
        } else {
            var breakdown: [SkillCategory: Double] = [:]
            for (skill, total) in skillTotalCounts where total > 0 {
                let right = skillCorrectCounts[skill, default: 0]
                breakdown[skill] = Double(right) / Double(total)
            }
            store.recordQuizAttempt(
                deck: deck,
                score: correctCount,
                total: deck.questions.count,
                perSkillAccuracy: breakdown
            )
            withAnimation {
                isQuizFinished = true
            }
        }
    }

    // MARK: - Final Summary & Diagnostic View

    private var quizSummaryReportView: some View {
        let percentage = Int((Double(correctCount) / Double(max(1, deck.questions.count)) * 100.0).rounded())

        return VStack(alignment: .leading, spacing: 20) {
            VStack(spacing: 12) {
                Image(systemName: percentage >= 75 ? "medal.fill" : "chart.line.uptrend.xyaxis.circle.fill")
                    .font(.system(size: 52))
                    .foregroundStyle(percentage >= 75 ? Color(red: 0.16, green: 0.52, blue: 0.48) : .orange)

                Text("\(correctCount) of \(deck.questions.count) Correct (\(percentage)%)")
                    .font(.title2.bold())

                Text(percentage >= 75 ? "Strong B1–B2 command! Keep your momentum going." : "Good effort! Review the skill breakdown below to see where to focus next.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )

            // Skill Breakdown from this Quiz/Test
            VStack(alignment: .leading, spacing: 12) {
                Text("Skill Diagnostic Breakdown")
                    .font(.headline)

                ForEach(SkillCategory.allCases) { skill in
                    if let total = skillTotalCounts[skill], total > 0 {
                        let right = skillCorrectCounts[skill, default: 0]
                        let ratio = Double(right) / Double(total)

                        HStack {
                            Label(skill.rawValue, systemImage: skill.iconName)
                                .font(.subheadline.weight(.medium))
                            Spacer()
                            Text("\(right)/\(total)")
                                .font(.caption.bold())
                            Text(ratio < 1.0 ? "Needs Practice" : "Solid")
                                .font(.caption2.weight(.bold))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 3)
                                .background((ratio < 1.0 ? Color.orange : Color.green).opacity(0.15))
                                .foregroundStyle(ratio < 1.0 ? .orange : .green)
                                .clipShape(Capsule())
                        }
                    }
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )

            Button {
                dismiss()
            } label: {
                Text("Return to Quizzes")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 52)
                    .background(Color(red: 0.16, green: 0.52, blue: 0.48))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            .buttonStyle(.plain)
        }
    }
}

#Preview("Quiz Hub") {
    QuizHubView(
        store: LearningStore(inMemoryDefaultsOnly: true),
        speechService: SpeechService()
    )
}

#Preview("Active Quiz Session") {
    ActiveQuizSessionView(
        deck: SampleContent.quizDecks[0],
        store: LearningStore(inMemoryDefaultsOnly: true),
        speechService: SpeechService()
    )
}
