import AVFoundation
import SwiftUI

/// Reads French aloud with the voice built into the device.
final class Speaker: NSObject, ObservableObject, AVSpeechSynthesizerDelegate {
    /// Position of the line being read by `sayAll`.
    @Published private(set) var currentLine: Int?

    private var queue: [ObjectIdentifier: Int] = [:]
    private var voice: AVSpeechSynthesisVoice?
    private var isReady = false

    // Nothing here touches the speech system until the first tap. Setting it up can take
    // seconds on a device, and doing that at launch would hold back the first screen.
    private lazy var synthesizer: AVSpeechSynthesizer = {
        let synthesizer = AVSpeechSynthesizer()
        synthesizer.delegate = self
        return synthesizer
    }()

    private func prepare() {
        guard !isReady else { return }
        isReady = true
        // Play even when the silent switch is on.
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio, options: .duckOthers)
        voice = AVSpeechSynthesisVoice(language: "fr-FR")
        // Searching all voices is slow, so look for a better one in the background.
        DispatchQueue.global(qos: .utility).async {
            let better = AVSpeechSynthesisVoice.speechVoices()
                .filter { $0.language == "fr-FR" && $0.quality.rawValue > AVSpeechSynthesisVoiceQuality.default.rawValue }
                .max { $0.quality.rawValue < $1.quality.rawValue }
            DispatchQueue.main.async { if let better { self.voice = better } }
        }
    }

    func say(_ text: String, slow: Bool = false) {
        prepare()
        stop()
        synthesizer.speak(utterance(text, slow: slow))
    }

    func sayAll(_ lines: [String]) {
        prepare()
        stop()
        for (index, line) in lines.enumerated() {
            let item = utterance(line, slow: false)
            item.postUtteranceDelay = 0.35
            queue[ObjectIdentifier(item)] = index
            synthesizer.speak(item)
        }
    }

    func stop() {
        guard isReady else { return }
        queue = [:]
        currentLine = nil
        if synthesizer.isSpeaking { synthesizer.stopSpeaking(at: .immediate) }
    }

    private func utterance(_ text: String, slow: Bool) -> AVSpeechUtterance {
        let item = AVSpeechUtterance(string: text.replacingOccurrences(of: " / ", with: ", "))
        item.voice = voice
        item.rate = AVSpeechUtteranceDefaultSpeechRate * (slow ? 0.6 : 0.9)
        return item
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didStart utterance: AVSpeechUtterance) {
        let id = ObjectIdentifier(utterance)
        DispatchQueue.main.async { if let line = self.queue[id] { self.currentLine = line } }
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        let id = ObjectIdentifier(utterance)
        DispatchQueue.main.async {
            guard let line = self.queue.removeValue(forKey: id) else { return }
            if self.queue.isEmpty && self.currentLine == line { self.currentLine = nil }
        }
    }
}
