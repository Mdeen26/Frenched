import Foundation

/// Builds practice exercises from the course material, so that every session is different.
enum Generators {
    static func spelling(_ words: [Word], count: Int = 10) -> [Exercise] {
        words.shuffled().prefix(count).map { word in
            Exercise(id: "spell.\(word.id)",
                     kind: .typed(prompt: word.en, sentence: nil, accepted: [word.fr], audio: word.fr, strict: true),
                     why: word.note ?? "")
        }
    }

    static func matching(_ words: [Word], pairs: Int = 5) -> Exercise? {
        var seen = Set<String>()
        let chosen = words.shuffled().filter { seen.insert($0.en).inserted }.prefix(pairs)
        guard chosen.count >= 3 else { return nil }
        return Exercise(id: "match.\(chosen.map(\.id).joined())",
                        kind: .match(chosen.map { Pair(fr: $0.fr, en: $0.en) }), why: "")
    }

    static func dictation(_ units: [Unit], count: Int = 8) -> [Exercise] {
        let lines = units.flatMap { $0.reading.lines.map { ($0.fr, $0.en) } + examples(in: $0).map { ($0.fr, $0.en) } }
            // Short, single sentences only.
            .filter { (2...9).contains($0.0.split(separator: " ").count) && !$0.0.contains("/") && !$0.0.contains("(") }
        var seen = Set<String>()
        return lines.shuffled().filter { seen.insert($0.0).inserted }.prefix(count).map { hear($0.0, $0.1) }
            .map { $0.withID("dictation.\($0.id)") }
    }

    static func sentences(_ units: [Unit], count: Int = 8) -> [Exercise] {
        let lines = units.flatMap(\.reading.lines).filter { (4...10).contains($0.fr.split(separator: " ").count) }
        return lines.shuffled().prefix(count).map { build($0.en, $0.fr) }
            .map { $0.withID("sentence.\($0.id)") }
    }

    static func conjugation(_ verbs: [Verb], tenses: [Tense], count: Int = 10) -> [Exercise] {
        guard !verbs.isEmpty, !tenses.isEmpty else { return [] }
        var result: [Exercise] = []
        var used = Set<String>()
        for _ in 0..<(count * 20) where result.count < count {
            guard let verb = verbs.randomElement(), let tense = tenses.randomElement(),
                  let person = (0..<6).randomElement(), let full = verb.full(tense, person) else { continue }
            let id = "verb.\(verb.id).\(tense.rawValue).\(person)"
            guard used.insert(id).inserted else { continue }
            result.append(conjugationExercise(id, verb, tense, person, full))
        }
        return result
    }

    private static func conjugationExercise(_ id: String, _ verb: Verb, _ tense: Tense, _ person: Int, _ full: String) -> Exercise {
        let who = tense == .imperative ? ["", "tu", "", "nous", "vous", ""][person] : Verb.pronouns[person]
        let accepted = agreementVariants(full)
        // The pronoun may be left out: "parlons" is as good as "nous parlons".
        let short = accepted.map { answer -> String in
            for prefix in ["j'", Verb.pronouns[person] + " "] where tense != .imperative && answer.hasPrefix(prefix) {
                return String(answer.dropFirst(prefix.count))
            }
            return answer
        }
        return Exercise(id: id,
                        kind: .typed(prompt: "**\(verb.infinitive)** (\(verb.en))\n\(tense.rawValue), **\(who)**",
                                     sentence: nil, accepted: accepted + short, audio: nil, strict: false),
                        why: tense.use)
    }

    /// "nous sommes allé(e)s" gives "nous sommes allés" and "nous sommes allées".
    static func agreementVariants(_ s: String) -> [String] {
        var forms = [s]
        for optional in ["(e)", "(s)"] {
            forms = forms.flatMap { form -> [String] in
                guard form.contains(optional) else { return [form] }
                return [form.replacingOccurrences(of: optional, with: ""),
                        form.replacingOccurrences(of: optional, with: String(optional.dropFirst().dropLast()))]
            }
        }
        return forms
    }

    static func numbers(in range: ClosedRange<Int>, count: Int = 8) -> [Exercise] {
        var picked = Set<Int>()
        let target = min(count, range.count)
        while picked.count < target { picked.insert(Int.random(in: range)) }
        return picked.shuffled().enumerated().map { index, n in
            let french = FrenchNumber.words(n)
            if index.isMultiple(of: 2) {
                return Exercise(id: "number.write.\(n)",
                                kind: .typed(prompt: "Write **\(n)** in words", sentence: nil,
                                             accepted: FrenchNumber.accepted(n), audio: nil, strict: true),
                                why: FrenchNumber.explanation(n))
            }
            return Exercise(id: "number.hear.\(n)",
                            kind: .typed(prompt: "Listen and type the number in digits", sentence: nil,
                                         accepted: [String(n)], audio: french, strict: true),
                            why: "**\(french)**. " + FrenchNumber.explanation(n))
        }
    }

    static func examples(in unit: Unit) -> [Example] {
        unit.pages.flatMap(\.blocks).flatMap { block -> [Example] in
            if case .examples(let items) = block { return items }
            return []
        }
    }
}
