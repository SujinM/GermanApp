//
//  SpeechService.swift
//  GermanApp
//
//  Hybrid German Audio Architecture:
//  1. Primary: Checks if a recorded native audio file (`.m4a`, `.mp3`, `.wav`) is available
//     in the App Bundle (`Bundle.main`) or downloaded in `Documents/AudioCache/<fileName>`.
//     Plays it via `AVAudioPlayer` with real-time adjustable playback rate (`enableRate = true`, 0.75x–1.25x).
//  2. Fallback: Seamlessly falls back to Apple's on-device `AVSpeechSynthesizer` (`de-DE`)
//     so every single German word, example sentence, user-added custom word, and transcript segment
//     has instant offline pronunciation.
//

import Foundation
import AVFoundation
import Combine

@MainActor
final class SpeechService: NSObject, ObservableObject, AVSpeechSynthesizerDelegate, AVAudioPlayerDelegate {
    @Published var isSpeaking: Bool = false
    @Published var currentSpokenID: String? = nil
    @Published var playbackSpeedMultiplier: Double = 1.0 // 0.75, 1.0, 1.15, 1.25
    @Published var lastPlaybackModeDescription: String = "On-Device iOS German Synthesis (de-DE)"

    private let synthesizer = AVSpeechSynthesizer()
    private var audioPlayer: AVAudioPlayer?
    private var queuedSegments: [(id: String, text: String, audioFileName: String?)] = []
    private var currentTrackID: String? = nil

    override init() {
        super.init()
        synthesizer.delegate = self
    }

    var availableSpeeds: [Double] {
        [0.75, 1.0, 1.15, 1.25]
    }

    func speedLabel(for multiplier: Double) -> String {
        if multiplier == 1.0 { return "1.0× Normal" }
        return String(format: "%.2g×", multiplier)
    }

    /// Resolves a local `.m4a` / `.mp3` / `.wav` file from either `Documents/AudioCache` or `Bundle.main`.
    func resolveLocalAudioURL(fileName: String?) -> URL? {
        guard let fileName = fileName, !fileName.isEmpty else { return nil }

        // 1. Check Documents/AudioCache for downloaded offline audio packs
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first
        if let cachedURL = docs?.appendingPathComponent("AudioCache").appendingPathComponent(fileName),
           FileManager.default.fileExists(atPath: cachedURL.path) {
            return cachedURL
        }

        // 2. Check App Bundle
        let nsName = fileName as NSString
        let base = nsName.deletingPathExtension
        let ext = nsName.pathExtension.isEmpty ? "m4a" : nsName.pathExtension
        return Bundle.main.url(forResource: base, withExtension: ext)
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

        // If the whole track has a single master audio file and no specific segment was requested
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
        queuedSegments.removeAll()
        if let player = audioPlayer, player.isPlaying {
            player.stop()
        }
        audioPlayer = nil
        if synthesizer.isSpeaking || synthesizer.isPaused {
            synthesizer.stopSpeaking(at: .immediate)
        }
        isSpeaking = false
        currentSpokenID = nil
        currentTrackID = nil
    }

    private func playNextInQueue(speedMultiplier: Double) {
        guard !queuedSegments.isEmpty else {
            isSpeaking = false
            currentSpokenID = nil
            currentTrackID = nil
            return
        }

        let next = queuedSegments.removeFirst()
        currentSpokenID = next.id
        isSpeaking = true

        // 1. Check if a recorded `.m4a` / `.mp3` audio file exists for this item
        if let fileURL = resolveLocalAudioURL(fileName: next.audioFileName),
           let player = try? AVAudioPlayer(contentsOf: fileURL) {
            player.delegate = self
            player.enableRate = true
            player.rate = Float(speedMultiplier)
            player.prepareToPlay()
            player.play()
            self.audioPlayer = player
            self.lastPlaybackModeDescription = "Recorded Native Audio (\(fileURL.lastPathComponent))"
            return
        }

        // 2. Fallback to Apple's on-device German speech synthesizer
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

    // MARK: - AVAudioPlayerDelegate

    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        Task { @MainActor in
            if !self.queuedSegments.isEmpty {
                self.playNextInQueue(speedMultiplier: self.playbackSpeedMultiplier)
            } else {
                self.isSpeaking = false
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
                self.currentSpokenID = nil
                self.currentTrackID = nil
            }
        }
    }

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        Task { @MainActor in
            if self.queuedSegments.isEmpty {
                self.isSpeaking = false
                self.currentSpokenID = nil
                self.currentTrackID = nil
            }
        }
    }
}
