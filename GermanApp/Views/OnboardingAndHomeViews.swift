//
//  OnboardingAndHomeViews.swift
//  GermanApp
//
//  Welcoming B1–B2 onboarding flow, calm daily home dashboard, progress analytics,
//  and offline/accessibility/reminder settings optimized for iPhone 16 Pro.
//

import SwiftUI

// MARK: - Shared UI Badges & Components

struct SkillLevelBadgeRow: View {
    let skill: SkillCategory
    let level: CEFRLevel
    var sourceStatus: ContentSourceStatus = .bundledOffline

    var body: some View {
        HStack(spacing: 8) {
            Label(skill.rawValue, systemImage: skill.iconName)
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 9)
                .padding(.vertical, 4)
                .background(skill.tintColor.opacity(0.14))
                .foregroundStyle(skill.tintColor)
                .clipShape(Capsule())

            Text(level.rawValue)
                .font(.caption.weight(.bold))
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(level.badgeColor.opacity(0.16))
                .foregroundStyle(level.badgeColor)
                .clipShape(Capsule())

            Spacer()

            Label(sourceStatus.rawValue, systemImage: sourceStatus == .bundledOffline ? "checkmark.icloud.fill" : "globe")
                .font(.caption2.weight(.medium))
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Welcoming Onboarding Flow

struct OnboardingView: View {
    @ObservedObject var store: LearningStore
    @State private var draftLevel: CEFRLevel = .b1
    @State private var draftGoal: DailyGoalMinutes = .ten
    @State private var draftReminders: Bool = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    VStack(alignment: .leading, spacing: 10) {
                        HStack(spacing: 10) {
                            Image(systemName: "character.book.closed.fill")
                                .font(.title2)
                                .foregroundStyle(.white)
                                .frame(width: 46, height: 46)
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 0.16, green: 0.52, blue: 0.48),
                                            Color(red: 0.23, green: 0.38, blue: 0.65)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                            VStack(alignment: .leading, spacing: 2) {
                                Text("KlarDeutsch · B1–B2")
                                    .font(.headline)
                                    .foregroundStyle(.secondary)
                                Text("Practical Daily German")
                                    .font(.title2.bold())
                            }
                        }

                        Text("Designed for English-speaking intermediate learners. Build real confidence in reading, vocabulary, listening, and grammar without noisy gamification.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(.top, 8)

                    // Step 1: Choose B1 or B2
                    VStack(alignment: .leading, spacing: 12) {
                        Label("1. Choose your starting level (changeable anytime)", systemImage: "slider.horizontal.3")
                            .font(.subheadline.weight(.semibold))

                        ForEach(CEFRLevel.allCases) { level in
                            Button {
                                withAnimation(.spring(response: 0.3)) {
                                    draftLevel = level
                                }
                            } label: {
                                HStack(alignment: .top, spacing: 14) {
                                    Text(level.rawValue)
                                        .font(.headline.bold())
                                        .foregroundStyle(.white)
                                        .frame(width: 44, height: 44)
                                        .background(level.badgeColor)
                                        .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))

                                    VStack(alignment: .leading, spacing: 4) {
                                        HStack {
                                            Text(level.title)
                                                .font(.headline)
                                                .foregroundStyle(.primary)
                                            Spacer()
                                            Image(systemName: draftLevel == level ? "checkmark.circle.fill" : "circle")
                                                .font(.title3)
                                                .foregroundStyle(draftLevel == level ? level.badgeColor : .secondary)
                                        }
                                        Text(level.shortDescription)
                                            .font(.footnote)
                                            .foregroundStyle(.secondary)
                                            .multilineTextAlignment(.leading)
                                    }
                                }
                                .padding(14)
                                .background(
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .fill(Color(.secondarySystemGroupedBackground))
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .stroke(draftLevel == level ? level.badgeColor : Color.clear, lineWidth: 2)
                                )
                                .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    // Step 2: Choose Daily Goal (5, 10, or 15 minutes)
                    VStack(alignment: .leading, spacing: 12) {
                        Label("2. Set a realistic daily practice goal", systemImage: "clock.fill")
                            .font(.subheadline.weight(.semibold))

                        ForEach(DailyGoalMinutes.allCases) { goal in
                            Button {
                                withAnimation(.spring(response: 0.3)) {
                                    draftGoal = goal
                                }
                            } label: {
                                HStack(spacing: 14) {
                                    VStack(alignment: .leading, spacing: 3) {
                                        Text(goal.label)
                                            .font(.headline)
                                            .foregroundStyle(.primary)
                                        Text(goal.subtitle)
                                            .font(.footnote)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                    Image(systemName: draftGoal == goal ? "checkmark.circle.fill" : "circle")
                                        .font(.title3)
                                        .foregroundStyle(draftGoal == goal ? Color(red: 0.16, green: 0.52, blue: 0.48) : .secondary)
                                }
                                .padding(14)
                                .background(
                                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                                        .fill(Color(.secondarySystemGroupedBackground))
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                                        .stroke(draftGoal == goal ? Color(red: 0.16, green: 0.52, blue: 0.48) : Color.clear, lineWidth: 2)
                                )
                                .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    // Step 3: Gentle Reminders & Honest Feature Disclosure
                    VStack(alignment: .leading, spacing: 10) {
                        Toggle(isOn: $draftReminders) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Enable a gentle evening reminder")
                                    .font(.subheadline.weight(.medium))
                                Text("Uses local iOS notifications only—easy to pause or adjust.")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(14)
                        .background(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(Color(.secondarySystemGroupedBackground))
                        )

                        HStack(alignment: .top, spacing: 10) {
                            Image(systemName: "info.circle.fill")
                                .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                            Text("All sample articles, dialogues, SRS flashcards, quizzes, and on-device German speech synthesis work offline right now. No external AI account or microphone speech recognition is required.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.horizontal, 4)
                    }

                    // Primary Start Button
                    Button {
                        store.selectedLevel = draftLevel
                        store.dailyGoal = draftGoal
                        store.remindersEnabled = draftReminders
                        if draftReminders {
                            store.updateReminderSchedule()
                        }
                        withAnimation(.easeInOut) {
                            store.hasCompletedOnboarding = true
                        }
                    } label: {
                        HStack {
                            Text("Start Learning (\(draftLevel.rawValue) · \(draftGoal.label))")
                                .font(.headline)
                            Image(systemName: "arrow.right")
                                .font(.headline)
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: 54)
                        .background(Color(red: 0.16, green: 0.52, blue: 0.48))
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .padding(.top, 4)
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Home Screen ("Today")

struct HomeDashboardView: View {
    @ObservedObject var store: LearningStore
    @State private var showingSettingsSheet = false

    private var goalProgress: Double {
        min(1.0, Double(store.minutesPracticedToday) / Double(max(1, store.dailyGoal.rawValue)))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Top Greeting & Level/Goal Summary Card
                    dailySummaryCard

                    // Quick Launch Banner for Today's Class Note (30 Nov 2026 · Erkundungen B2 4A)
                    if let todayNote = store.classNotesByDate.first {
                        Button {
                            store.activeTab = .classNotes
                        } label: {
                            HStack(spacing: 14) {
                                Image(systemName: "calendar.day.timeline.left")
                                    .font(.title2)
                                    .foregroundStyle(.white)
                                    .frame(width: 46, height: 46)
                                    .background(Color(red: 0.25, green: 0.38, blue: 0.68))
                                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                                VStack(alignment: .leading, spacing: 3) {
                                    HStack(spacing: 6) {
                                        Text(todayNote.displayDateLabel)
                                            .font(.caption.weight(.bold))
                                            .foregroundStyle(Color(red: 0.25, green: 0.38, blue: 0.68))
                                        Text("· MP3 Ready")
                                            .font(.caption.weight(.semibold))
                                            .foregroundStyle(.secondary)
                                    }
                                    Text("Class Notes: \(todayNote.courseTitle)")
                                        .font(.subheadline.weight(.bold))
                                        .foregroundStyle(.primary)
                                    Text("Tap to open Listening (\(todayNote.listeningSection.audioFileName)), Reading, Quiz & Vocab")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                        .multilineTextAlignment(.leading)
                                }

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(.secondary)
                            }
                            .padding(14)
                            .background(
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .fill(Color(.secondarySystemGroupedBackground))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .stroke(Color(red: 0.25, green: 0.38, blue: 0.68).opacity(0.35), lineWidth: 1.5)
                            )
                            .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }

                    // Today's Personalized Learning Plan
                    dailyLearningPlanSection

                    // Skill Progress & Diagnostic Focus
                    skillProgressSection

                    // Transparency & Offline Content Status Card
                    offlineAndServiceDisclosureCard
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Today's German")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Menu {
                        Picker("Active Focus Level", selection: $store.selectedLevel) {
                            ForEach(CEFRLevel.allCases) { level in
                                Text(level.title).tag(level)
                            }
                        }
                        Picker("Daily Goal", selection: $store.dailyGoal) {
                            ForEach(DailyGoalMinutes.allCases) { goal in
                                Text(goal.label).tag(goal)
                            }
                        }
                    } label: {
                        HStack(spacing: 5) {
                            Text(store.selectedLevel.rawValue)
                                .font(.subheadline.bold())
                            Image(systemName: "chevron.down")
                                .font(.caption2.bold())
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(store.selectedLevel.badgeColor.opacity(0.16))
                        .foregroundStyle(store.selectedLevel.badgeColor)
                        .clipShape(Capsule())
                    }
                    .accessibilityLabel("Change CEFR level or daily goal")
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingSettingsSheet = true
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .font(.body.weight(.semibold))
                            .padding(8)
                            .background(Color(.tertiarySystemFill))
                            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                            .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Learning Settings and Offline Packs")
                }
            }
            .sheet(isPresented: $showingSettingsSheet) {
                LearnerSettingsSheet(store: store)
            }
        }
    }

    // MARK: - Summary Card

    private var dailySummaryCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .center, spacing: 16) {
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.22), lineWidth: 8)
                        .frame(width: 74, height: 74)

                    Circle()
                        .trim(from: 0, to: goalProgress)
                        .stroke(Color.white, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .frame(width: 74, height: 74)

                    VStack(spacing: 0) {
                        Text("\(store.minutesPracticedToday)")
                            .font(.title3.bold())
                            .foregroundStyle(.white)
                        Text("of \(store.dailyGoal.rawValue)m")
                            .font(.caption2)
                            .foregroundStyle(.white.opacity(0.85))
                    }
                }

                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text("\(store.selectedLevel.title)")
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.white.opacity(0.2))
                            .foregroundStyle(.white)
                            .clipShape(Capsule())

                        Spacer()

                        Label("\(store.streakDays)d consistency", systemImage: "calendar.badge.checkmark")
                            .font(.caption.weight(.medium))
                            .foregroundStyle(.white.opacity(0.92))
                    }

                    Text(goalProgress >= 1.0 ? "Daily goal reached—klasse!" : "Short, steady sessions build fluency.")
                        .font(.headline)
                        .foregroundStyle(.white)

                    Text("\(store.dueReviewVocabularyItems.count) review words due · \(store.completedReadingIDs.count)/\(SampleContent.readingPassages.count) texts read")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.88))
                }
            }
        }
        .padding(18)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.14, green: 0.46, blue: 0.43),
                    Color(red: 0.20, green: 0.35, blue: 0.58)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    // MARK: - Daily Learning Plan Section

    private var dailyLearningPlanSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Today's \(store.dailyGoal.rawValue)-Minute Plan")
                    .font(.headline)
                Spacer()
                Text("Tap to jump in")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            ForEach(store.dailyPlanTasks) { task in
                Button {
                    store.activeTab = task.targetTab
                } label: {
                    HStack(spacing: 14) {
                        Image(systemName: task.isCompleted ? "checkmark.circle.fill" : task.skill.iconName)
                            .font(.title3)
                            .foregroundStyle(task.isCompleted ? .green : task.skill.tintColor)
                            .frame(width: 42, height: 42)
                            .background((task.isCompleted ? Color.green : task.skill.tintColor).opacity(0.14))
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                        VStack(alignment: .leading, spacing: 3) {
                            HStack(spacing: 6) {
                                Text(task.skill.rawValue)
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(task.skill.tintColor)
                                Text("· \(task.level.rawValue)")
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(.secondary)
                                Text("· \(task.estimatedMinutes) min")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Text(task.title)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(.primary)
                                .multilineTextAlignment(.leading)
                            Text(task.subtitle)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.leading)
                        }

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)
                    }
                    .padding(14)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(.secondarySystemGroupedBackground))
                    )
                    .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
    }

    // MARK: - Skill Progress & Diagnostic Focus

    private var skillProgressSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Skill Balance & Progress")
                    .font(.headline)
                Spacer()
                if let weakest = store.skillsNeedingPractice.first {
                    Text("Focus: \(weakest.rawValue)")
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 9)
                        .padding(.vertical, 4)
                        .background(weakest.tintColor.opacity(0.15))
                        .foregroundStyle(weakest.tintColor)
                        .clipShape(Capsule())
                }
            }

            VStack(spacing: 14) {
                ForEach(SkillCategory.allCases) { skill in
                    let score = store.masteryScore(for: skill)
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Label(skill.rawValue, systemImage: skill.iconName)
                                .font(.subheadline.weight(.medium))
                                .foregroundStyle(.primary)
                            Spacer()
                            Text("\(Int((score * 100).rounded()))%")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.secondary)
                        }
                        ProgressView(value: score)
                            .tint(skill.tintColor)
                    }
                }

                Divider()

                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "sparkles.rectangle.stack.fill")
                        .foregroundStyle(Color(red: 0.25, green: 0.38, blue: 0.68))
                    VStack(alignment: .leading, spacing: 4) {
                        if let firstWeak = store.skillsNeedingPractice.first {
                            Text("Recommended next practice: \(firstWeak.rawValue)")
                                .font(.footnote.weight(.semibold))
                            Text("Take the Weekly Progress Test in the Quizzes tab anytime to update your diagnostic breakdown across Reading, Vocabulary, Listening, and Grammar.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )
        }
    }

    // MARK: - Honest Offline vs. External Content Disclosure

    private var offlineAndServiceDisclosureCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Label("Offline Sample Content vs. External Services", systemImage: "checkmark.shield.fill")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Color(red: 0.16, green: 0.52, blue: 0.48))
                Spacer()
            }

            Text("• **Bundled Offline Lessons**: 4 full B1–B2 reading texts with tap-word lookup, 17 topic vocabulary cards with SRS scheduling, 3 multi-segment listening tracks, and 3 interactive quizzes are stored on-device.\n• **Audio Playback**: Uses Apple's built-in on-device German (`de-DE`) speech synthesizer with speed control (0.75×–1.25×).\n• **External Services**: Cloud podcast streams or live tutor feeds are clearly marked in Settings as external and are not required to use any feature of this app.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
    }
}

// MARK: - Settings, Reminders, Offline Packs & Accessibility Sheet

struct LearnerSettingsSheet: View {
    @ObservedObject var store: LearningStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Learning Level & Daily Goal") {
                    Picker("Target CEFR Level", selection: $store.selectedLevel) {
                        ForEach(CEFRLevel.allCases) { level in
                            Text(level.title).tag(level)
                        }
                    }

                    Picker("Daily Goal", selection: $store.dailyGoal) {
                        ForEach(DailyGoalMinutes.allCases) { goal in
                            Text(goal.label).tag(goal)
                        }
                    }

                    Toggle("Show both B1 & B2 lessons in lists", isOn: $store.showAllLevelsInLists)
                }

                Section {
                    Toggle("Daily Practice Reminder", isOn: $store.remindersEnabled)
                        .onChange(of: store.remindersEnabled) { _, _ in
                            store.updateReminderSchedule()
                        }

                    if store.remindersEnabled {
                        Stepper("Hour: \(String(format: "%02d", store.reminderHour)):00", value: $store.reminderHour, in: 6...22)
                            .onChange(of: store.reminderHour) { _, _ in
                                store.updateReminderSchedule()
                            }
                        Stepper("Minute: :\(String(format: "%02d", store.reminderMinute))", value: $store.reminderMinute, in: 0...45, step: 15)
                            .onChange(of: store.reminderMinute) { _, _ in
                                store.updateReminderSchedule()
                            }
                    }
                } header: {
                    Text("Gentle Reminders")
                } footer: {
                    Text(store.reminderStatusNote)
                }

                Section("Appearance & Accessibility") {
                    Picker("Theme", selection: $store.appearancePreference) {
                        Text("System").tag(0)
                        Text("Light").tag(1)
                        Text("Dark").tag(2)
                    }
                    .pickerStyle(.segmented)

                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text("German Text Size Scale")
                            Spacer()
                            Text("\(Int((store.comfortableReadingFontScale * 100).rounded()))%")
                                .foregroundStyle(.secondary)
                        }
                        Slider(value: $store.comfortableReadingFontScale, in: 0.95...1.35, step: 0.05)
                    }

                    Toggle("High-Contrast Card Borders", isOn: $store.highContrastCards)
                }

                Section {
                    OfflinePackRow(
                        title: "B1 Core Reading, Vocab & Audio Pack",
                        subtitle: "Bundled offline · Articles, dialogues & rail announcements",
                        isDownloaded: true,
                        isExternal: false
                    )
                    OfflinePackRow(
                        title: "B2 Upper-Intermediate Nuance Pack",
                        subtitle: "Bundled offline · Night train story, repair article & hybrid work audio",
                        isDownloaded: true,
                        isExternal: false
                    )
                    OfflinePackRow(
                        title: "Live Tagesschau & DLF News Feed",
                        subtitle: "Requires External Service · Not bundled offline",
                        isDownloaded: false,
                        isExternal: true
                    )
                } header: {
                    Text("Offline Access & Content Sources")
                } footer: {
                    Text("All bundled B1 and B2 lessons work completely offline. Items labeled 'Requires External Service' indicate optional external feeds that are not simulated or faked.")
                }

                Section("Reset Onboarding") {
                    Button(role: .destructive) {
                        store.hasCompletedOnboarding = false
                        dismiss()
                    } label: {
                        Label("Re-open Welcome Onboarding Flow", systemImage: "arrow.counterclockwise")
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
            .navigationTitle("Learner Settings")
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

private struct OfflinePackRow: View {
    let title: String
    let subtitle: String
    let isDownloaded: Bool
    let isExternal: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: isExternal ? "network" : "checkmark.icloud.fill")
                .font(.title3)
                .foregroundStyle(isExternal ? .orange : Color(red: 0.16, green: 0.52, blue: 0.48))

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.weight(.medium))
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(isExternal ? "External" : "Offline Ready")
                .font(.caption2.weight(.semibold))
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background((isExternal ? Color.orange : Color.green).opacity(0.15))
                .foregroundStyle(isExternal ? .orange : .green)
                .clipShape(Capsule())
        }
    }
}

#Preview("Home Dashboard") {
    HomeDashboardView(
        store: LearningStore(inMemoryDefaultsOnly: true)
    )
}

#Preview("Welcome Onboarding") {
    OnboardingView(
        store: LearningStore(inMemoryDefaultsOnly: true)
    )
}

#Preview("Learner Settings") {
    LearnerSettingsSheet(
        store: LearningStore(inMemoryDefaultsOnly: true)
    )
}
