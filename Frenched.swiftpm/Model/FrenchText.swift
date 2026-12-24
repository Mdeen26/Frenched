import Foundation

extension String {
    /// Splits "a|b|c" into trimmed cells.
    var cells: [String] {
        split(separator: "|", omittingEmptySubsequences: false)
            .map { $0.trimmingCharacters(in: .whitespaces) }
    }

    /// French typography: curly apostrophes, and a narrow no-break space before ? ! : ; and inside « ».
    /// Content files can therefore be typed with ordinary keys.
    var typeset: String {
        var s = replacingOccurrences(of: "'", with: "\u{2019}")
        for mark in ["?", "!", ":", ";", "»"] {
            s = s.replacingOccurrences(of: " " + mark, with: "\u{202F}" + mark)
        }
        return s.replacingOccurrences(of: "« ", with: "«\u{202F}")
    }

    /// Puts the answer in the gap and removes hints in brackets such as "(être)".
    func fillingGap(with answer: String) -> String {
        replacingOccurrences(of: #"\s*\([^)]*\)"#, with: "", options: .regularExpression)
            .replacingOccurrences(of: "___", with: answer)
            .replacingOccurrences(of: "' ", with: "'")
    }

    /// True when "je" becomes "j'" in front of this word. All the app's h- verbs have a silent h.
    var startsWithVowelSound: Bool {
        guard let first = folding(options: [.diacriticInsensitive, .caseInsensitive], locale: nil).first else { return false }
        return "aeiouhœ".contains(first)
    }
}

/// Marks typed answers, and tells an accent slip apart from a real mistake.
enum AnswerChecker {
    enum Verdict: Equatable {
        case correct
        /// Right letters, but an accent, ç, œ or hyphen is missing or wrong.
        case accentSlip
        case wrong
    }

    static func check(_ typed: String, against accepted: [String]) -> Verdict {
        let mine = normalise(typed)
        if mine.isEmpty { return .wrong }
        if accepted.contains(where: { normalise($0) == mine }) { return .correct }
        if accepted.contains(where: { bare($0) == bare(typed) }) { return .accentSlip }
        return .wrong
    }

    /// Ignores capitals, punctuation and spacing, but keeps accents.
    static func normalise(_ s: String) -> String {
        var t = s.precomposedStringWithCanonicalMapping.lowercased()
        for apostrophe in ["\u{2019}", "\u{2018}", "`", "\u{00B4}"] {
            t = t.replacingOccurrences(of: apostrophe, with: "'")
        }
        t = String(t.map { ".,!?;:«»\"“”…()".contains($0) || $0.isWhitespace ? " " : $0 })
        t = t.split(separator: " ").joined(separator: " ")
        return t.replacingOccurrences(of: "' ", with: "'").replacingOccurrences(of: " '", with: "'")
    }

    /// Also ignores accents, ligatures and hyphens.
    static func bare(_ s: String) -> String {
        normalise(s)
            .replacingOccurrences(of: "œ", with: "oe")
            .replacingOccurrences(of: "-", with: " ")
            .folding(options: .diacriticInsensitive, locale: nil)
    }
}

/// Compares a typed word with the right one, letter by letter.
enum SpellingDiff {
    struct Mark: Hashable {
        let letter: Character
        let ok: Bool
    }

    /// Every letter of `answer`, marked with whether the learner had it in place.
    static func marks(typed: String, answer: String) -> [Mark] {
        func key(_ c: Character) -> String {
            let s = String(c).lowercased()
            return s == "\u{2019}" ? "'" : s
        }
        let a = Array(answer), b = Array(typed.precomposedStringWithCanonicalMapping)
        guard !a.isEmpty else { return [] }
        var table = Array(repeating: Array(repeating: 0, count: b.count + 1), count: a.count + 1)
        for i in stride(from: a.count - 1, through: 0, by: -1) {
            for j in stride(from: b.count - 1, through: 0, by: -1) {
                table[i][j] = key(a[i]) == key(b[j]) ? table[i + 1][j + 1] + 1 : max(table[i + 1][j], table[i][j + 1])
            }
        }
        var i = 0, j = 0
        var result: [Mark] = []
        while i < a.count {
            if j < b.count, key(a[i]) == key(b[j]) {
                result.append(Mark(letter: a[i], ok: true)); i += 1; j += 1
            } else if j < b.count, table[i][j + 1] > table[i + 1][j] {
                j += 1
            } else {
                // Spaces and final punctuation are never spelling mistakes.
                result.append(Mark(letter: a[i], ok: " .,!?\u{202F}".contains(a[i]))); i += 1
            }
        }
        return result
    }
}
