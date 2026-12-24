import AVFoundation
import SwiftUI

/// Reads French aloud with the voice built into the device.
final class Speaker: NSObject, ObservableObject, AVSpeechSynthesizerDelegate {
    /// Position of the line being read by `sayAll`.
    @Published private(set) var currentLine: Int?

    private let synthesizer = AVSpeechSynthesizer()
    private var queue: [ObjectIdentifier: Int] = [:]
    private let voice: AVSpeechSynthesisVoice?

    override init() {
        // Prefer a downloaded enhanced or premium voice, otherwise the system's default French voice.
        let better = AVSpeechSynthesisVoice.speechVoices()
            .filter { $0.language == "fr-FR" && $0.quality.rawValue > AVSpeechSynthesisVoiceQuality.default.rawValue }
            .max { $0.quality.rawValue < $1.quality.rawValue }
        voice = better ?? AVSpeechSynthesisVoice(language: "fr-FR")
        super.init()
        synthesizer.delegate = self
        // Play even when the silent switch is on.
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio, options: .duckOthers)
    }

    func say(_ text: String, slow: Bool = false) {
        stop()
        synthesizer.speak(utterance(text, slow: slow))
    }

    func sayAll(_ lines: [String]) {
        stop()
        for (index, line) in lines.enumerated() {
            let item = utterance(line, slow: false)
            item.postUtteranceDelay = 0.35
            queue[ObjectIdentifier(item)] = index
            synthesizer.speak(item)
        }
    }

    func stop() {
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
