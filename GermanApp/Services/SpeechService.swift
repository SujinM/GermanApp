//
//  SpeechService.swift
//  GermanApp
//
//  Advanced Hybrid German Audio & MP3 Transport Engine:
//  1. Primary MP3 / Audio Player (`AVAudioPlayer`):
//     - Play, Pause (preserving current timestamp), Resume, and Restart
//     - Move backward (-30s, -10s) and Move forward (+10s, +30s)
//     - Smooth timeline slider scrubbing with elapsed (`0:00`) and remaining (`-3:45`) timestamps
//     - Variable playback rate (`0.75×`, `0.9×`, `1.0×`, `1.15×`, `1.25×`)
//  2. Fallback On-Device Synthesizer (`AVSpeechSynthesizer` `de-DE`):
//     - Plays any German word, sentence, or custom vocabulary item immediately offline.
//

import Foundation
import AVFoundation
import Combine

@MainActor
final class SpeechService: NSObject, ObservableObject, AVSpeechSynthesizerDelegate, AVAudioPlayerDelegate {
    @Published var isSpeaking: Bool = false
    @Published var isPaused: Bool = false
    @Published var currentSpokenID: String? = nil
    @Published var playbackSpeedMultiplier: Double = 1.0 // 0.75, 0.9, 1.0, 1.15, 1.25
    @Published var lastPlaybackModeDescription: String = "On-Device iOS German Synthesis (de-DE)"

    // MP3 / AVAudioPlayer Timeline Tracking
    @Published var audioCurrentTime: TimeInterval = 0
    @Published var audioDuration: TimeInterval = 0
    @Published var isPlayingBundledAudioFile: Bool = false
    @Published var loadedAudioFileName: String? = nil

    private let synthesizer = AVSpeechSynthesizer()
    private var audioPlayer: AVAudioPlayer?
    private var progressTimer: Timer?
    private var queuedSegments: [(id: String, text: String, audioFileName: String?)] = []
    private var currentTrackID: String? = nil

    override init() {
        super.init()
        synthesizer.delegate = self
    }

    var availableSpeeds: [Double] {
        [0.75, 0.9, 1.0, 1.15, 1.25]
    }

    func speedLabel(for multiplier: Double) -> String {
        if multiplier == 1.0 { return "1.0× Normal" }
        return String(format: "%.2g×", multiplier)
    }

    func formatTimestamp(_ seconds: TimeInterval) -> String {
        guard seconds.isFinite && seconds >= 0 else { return "0:00" }
        let total = Int(seconds.rounded())
        let mins = total / 60
        let secs = total % 60
        return String(format: "%d:%02d", mins, secs)
    }

    /// Resolves a local `.mp3` / `.m4a` / `.wav` file from `Documents/AudioCache` or `Bundle.main`.
    func resolveLocalAudioURL(fileName: String?) -> URL? {
        guard let fileName = fileName, !fileName.isEmpty else { return nil }

        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first
        if let cachedURL = docs?.appendingPathComponent("AudioCache").appendingPathComponent(fileName),
           FileManager.default.fileExists(atPath: cachedURL.path) {
            return cachedURL
        }

        let nsName = fileName as NSString
        let base = nsName.deletingPathExtension
        let ext = nsName.pathExtension.isEmpty ? "mp3" : nsName.pathExtension
        if let url = Bundle.main.url(forResource: base, withExtension: ext) {
            return url
        }
        return Bundle.main.url(forResource: base, withExtension: ext, subdirectory: "Resources")
    }

    /// Preloads metadata/duration for an MP3 file so the player shows the total duration even before pressing Play.
    func preloadBundledAudioIfNeeded(named fileName: String, id: String) {
        guard !fileName.isEmpty else { return }
        if loadedAudioFileName == fileName, audioPlayer != nil { return }
        guard let fileURL = resolveLocalAudioURL(fileName: fileName),
              let player = try? AVAudioPlayer(contentsOf: fileURL) else { return }
        player.delegate = self
        player.enableRate = true
        player.rate = Float(playbackSpeedMultiplier)
        player.prepareToPlay()
        self.audioPlayer = player
        self.loadedAudioFileName = fileName
        self.isPlayingBundledAudioFile = true
        self.audioDuration = player.duration
        self.audioCurrentTime = player.currentTime
    }

    /// Toggles Play / Pause (preserving position) for a bundled MP3 file such as `10_erkundungen_b2_4A.mp3`.
    func togglePlayPauseBundledAudio(named fileName: String, id: String, fallbackText: String = "") {
        // If already loaded with this file, toggle pause/resume cleanly
        if loadedAudioFileName == fileName, let player = audioPlayer {
            if player.isPlaying {
                player.pause()
                progressTimer?.invalidate()
                isSpeaking = false
                isPaused = true
                return
            } else {
                try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio)
                try? AVAudioSession.sharedInstance().setActive(true)
                player.enableRate = true
                player.rate = Float(playbackSpeedMultiplier)
                player.play()
                currentSpokenID = id
                isSpeaking = true
                isPaused = false
                isPlayingBundledAudioFile = true
                startProgressTimer()
                return
            }
        }

        // Otherwise load and start from beginning
        playBundledAudioFile(named: fileName, id: id, fallbackText: fallbackText)
    }

    /// Directly plays a bundled or cached `.mp3` / `.m4a` file from the beginning.
    func playBundledAudioFile(named fileName: String, id: String, fallbackText: String = "") {
        stop()
        loadedAudioFileName = fileName
        queuedSegments = [(id: id, text: fallbackText, audioFileName: fileName)]
        playNextInQueue(speedMultiplier: playbackSpeedMultiplier)
    }

    func pauseAudio() {
        if let player = audioPlayer, player.isPlaying {
            player.pause()
            progressTimer?.invalidate()
            isSpeaking = false
            isPaused = true
        } else if synthesizer.isSpeaking {
            synthesizer.pauseSpeaking(at: .word)
            isSpeaking = false
            isPaused = true
        }
    }

    func resumeAudio() {
        if let player = audioPlayer, !player.isPlaying {
            player.enableRate = true
            player.rate = Float(playbackSpeedMultiplier)
            player.play()
            isSpeaking = true
            isPaused = false
            startProgressTimer()
        } else if synthesizer.isPaused {
            synthesizer.continueSpeaking()
            isSpeaking = true
            isPaused = false
        }
    }

    func restartAudio() {
        guard let player = audioPlayer else { return }
        player.currentTime = 0
        audioCurrentTime = 0
        if !player.isPlaying {
            player.enableRate = true
            player.rate = Float(playbackSpeedMultiplier)
            player.play()
            isSpeaking = true
            isPaused = false
            startProgressTimer()
        }
    }

    func seekAudio(to seconds: TimeInterval) {
        guard let player = audioPlayer else { return }
        let clamped = max(0, min(player.duration, seconds))
        player.currentTime = clamped
        audioCurrentTime = clamped
    }

    func skipAudio(by deltaSeconds: TimeInterval) {
        guard let player = audioPlayer else { return }
        seekAudio(to: player.currentTime + deltaSeconds)
    }

    func updateLivePlaybackSpeed(_ multiplier: Double) {
        playbackSpeedMultiplier = multiplier
        if let player = audioPlayer {
            player.enableRate = true
            player.rate = Float(multiplier)
        }
    }

    /// Speaks a single German word, phrase, or example sentence (using recorded audio if present, otherwise on-device TTS).
    func speakGerman(_ text: String, id: String? = nil, audioFileName: String? = nil, speedMultiplier: Double? = nil) {
        stop()
        let effectiveSpeed = speedMultiplier ?? playbackSpeedMultiplier
        queuedSegments = [(id: id ?? "single", text: text, audioFileName: audioFileName)]
        playNextInQueue(speedMultiplier: effectiveSpeed)
    }

    /// Plays an entire multi-segment listening track sequentially with adjustable speed.
    func playListeningTrack(_ track: ListeningTrack, startingAtSegmentID: String? = nil) {
        stop()
        currentTrackID = track.id

        if startingAtSegmentID == nil, let trackAudioFile = track.bundledAudioFileName,
           resolveLocalAudioURL(fileName: trackAudioFile) != nil {
            queuedSegments = [(id: track.id, text: track.segments.map(\.germanText).joined(separator: " "), audioFileName: trackAudioFile)]
            playNextInQueue(speedMultiplier: playbackSpeedMultiplier)
            return
        }

        var segments = track.segments
        if let startID = startingAtSegmentID,
           let startIndex = segments.firstIndex(where: { $0.id == startID }) {
            segments = Array(segments[startIndex...])
        }

        queuedSegments = segments.map { (id: $0.id, text: $0.germanText, audioFileName: $0.audioFileName) }
        playNextInQueue(speedMultiplier: playbackSpeedMultiplier)
    }

    func stop() {
        progressTimer?.invalidate()
        progressTimer = nil
        queuedSegments.removeAll()
        if let player = audioPlayer, player.isPlaying {
            player.stop()
        }
        audioPlayer = nil
        loadedAudioFileName = nil
        if synthesizer.isSpeaking || synthesizer.isPaused {
            synthesizer.stopSpeaking(at: .immediate)
        }
        isSpeaking = false
        isPaused = false
        isPlayingBundledAudioFile = false
        audioCurrentTime = 0
        currentSpokenID = nil
        currentTrackID = nil
    }

    private func playNextInQueue(speedMultiplier: Double) {
        guard !queuedSegments.isEmpty else {
            isSpeaking = false
            isPaused = false
            isPlayingBundledAudioFile = false
            currentSpokenID = nil
            currentTrackID = nil
            return
        }

        let next = queuedSegments.removeFirst()
        currentSpokenID = next.id
        isSpeaking = true
        isPaused = false

        // 1. Check if a recorded `.mp3` / `.m4a` audio file exists for this item
        if let fileURL = resolveLocalAudioURL(fileName: next.audioFileName),
           let player = try? AVAudioPlayer(contentsOf: fileURL) {
            try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio)
            try? AVAudioSession.sharedInstance().setActive(true)
            player.delegate = self
            player.enableRate = true
            player.rate = Float(speedMultiplier)
            player.prepareToPlay()
            player.play()
            self.audioPlayer = player
            self.loadedAudioFileName = next.audioFileName
            self.isPlayingBundledAudioFile = true
            self.audioDuration = player.duration
            self.audioCurrentTime = player.currentTime
            self.lastPlaybackModeDescription = "Bundled MP3 Audio (\(fileURL.lastPathComponent))"
            startProgressTimer()
            return
        }

        // 2. Fallback to Apple's on-device German speech synthesizer
        self.isPlayingBundledAudioFile = false
        self.lastPlaybackModeDescription = "On-Device iOS German Synthesis (de-DE)"
        let utterance = AVSpeechUtterance(string: next.text)
        utterance.voice = AVSpeechSynthesisVoice(language: "de-DE")

        let baseRate = Double(AVSpeechUtteranceDefaultSpeechRate) * 0.94
        let scaledRate = max(0.28, min(0.65, baseRate * speedMultiplier))
        utterance.rate = Float(scaledRate)
        utterance.pitchMultiplier = 1.0
        utterance.postUtteranceDelay = 0.25

        synthesizer.speak(utterance)
    }

    private func startProgressTimer() {
        progressTimer?.invalidate()
        progressTimer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { [weak self] _ in
            Task { @MainActor in
                guard let self = self, let player = self.audioPlayer else { return }
                self.audioCurrentTime = player.currentTime
                self.audioDuration = player.duration
            }
        }
    }

    // MARK: - AVAudioPlayerDelegate

    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        Task { @MainActor in
            self.progressTimer?.invalidate()
            self.progressTimer = nil
            if !self.queuedSegments.isEmpty {
                self.playNextInQueue(speedMultiplier: self.playbackSpeedMultiplier)
            } else {
                self.isSpeaking = false
                self.isPaused = false
                self.audioCurrentTime = 0
                self.currentSpokenID = nil
                self.currentTrackID = nil
            }
        }
    }

    // MARK: - AVSpeechSynthesizerDelegate

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        Task { @MainActor in
            if !self.queuedSegments.isEmpty {
                self.playNextInQueue(speedMultiplier: self.playbackSpeedMultiplier)
            } else {
                self.isSpeaking = false
                self.isPaused = false
                self.currentSpokenID = nil
                self.currentTrackID = nil
            }
        }
    }

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        Task { @MainActor in
            if self.queuedSegments.isEmpty {
                self.isSpeaking = false
                self.isPaused = false
                self.currentSpokenID = nil
                self.currentTrackID = nil
            }
        }
    }
}
