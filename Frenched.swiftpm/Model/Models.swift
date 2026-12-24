import Foundation

// MARK: - Vocabulary

enum Gender: String, Codable, Hashable {
    case m, f
    var label: String { self == .m ? "masculine" : "feminine" }
}

struct Word: Identifiable, Hashable {
    let fr: String
    let en: String
    let gender: Gender?
    let note: String?
    var id: String { fr }

    /// The noun without its article: "le pain" becomes "pain".
    var bare: String {
        for article in ["le ", "la ", "les ", "l'", "un ", "une ", "des "] where fr.hasPrefix(article) {
            return String(fr.dropFirst(article.count))
        }
        return fr
    }
}

/// Makes a word. Gender is worked out from le/la/un/une; give it yourself for l' and les.
func w(_ fr: String, _ en: String, _ gender: Gender? = nil, note: String? = nil) -> Word {
    var g = gender
    if g == nil {
        if fr.hasPrefix("le ") || fr.hasPrefix("un ") { g = .m }
        if fr.hasPrefix("la ") || fr.hasPrefix("une ") { g = .f }
    }
    return Word(fr: fr, en: en, gender: g, note: note)
}

// MARK: - Lessons

struct Example: Hashable {
    let fr: String
    let en: String
}

struct LessonTable: Hashable {
    let headers: [String]
    let rows: [[String]]
    /// Which columns are read aloud when a row is tapped.
    let spoken: [Int]

    func speech(for row: [String]) -> String {
        spoken.compactMap { $0 < row.count ? row[$0] : nil }
            .joined(separator: " ")
            .replacingOccurrences(of: "' ", with: "'")
    }
}

enum Block: Hashable {
    case text(String)
    case table(LessonTable)
    case examples([Example])
    case tip(String)
    case warning(String)

    /// Cells are separated with "|", so tables stay easy to read and edit.
    static func grid(_ headers: String, _ rows: [String], say: [Int] = [0]) -> Block {
        .table(LessonTable(headers: headers.cells, rows: rows.map(\.cells), spoken: say))
    }

    /// Each line is "French|English".
    static func ex(_ lines: [String]) -> Block {
        .examples(lines.map(\.cells).map { Example(fr: $0[0], en: $0.count > 1 ? $0[1] : "") })
    }
}

struct Page: Hashable {
    let title: String
    let blocks: [Block]
    let check: Exercise?

    init(_ title: String, _ blocks: [Block], check: Exercise? = nil) {
        self.title = title
        self.blocks = blocks
        self.check = check
    }
}

// MARK: - Reading

struct ReadingLine: Hashable {
    let speaker: String
    let fr: String
    let en: String
}

struct Reading: Hashable {
    let title: String
    let intro: String
    let lines: [ReadingLine]
    var questions: [Exercise]

    /// Each line is "Speaker|French|English". Leave the speaker empty for prose.
    init(_ title: String, intro: String, _ lines: [String], questions: [Exercise]) {
        self.title = title
        self.intro = intro
        self.lines = lines.map(\.cells).map { ReadingLine(speaker: $0[0], fr: $0[1], en: $0[2]) }
        self.questions = questions
    }
}

struct Story: Identifiable, Hashable {
    let id: String
    let level: String
    let icon: String
    var reading: Reading
}

// MARK: - Exercises

struct Pair: Hashable {
    let fr: String
    let en: String
}

struct Exercise: Identifiable, Hashable {
    enum Kind: Hashable {
        /// `options[0]` is the right answer; the app shuffles before showing.
        case choice(prompt: String, options: [String], audio: String?)
        /// Typed answer. `sentence` holds "___" when it is a gap-fill.
        case typed(prompt: String, sentence: String?, accepted: [String], audio: String?, strict: Bool)
        case dictation(fr: String, en: String)
        case order(en: String, accepted: [String], extra: [String])
        case match([Pair])
    }

    var id: String
    let kind: Kind
    let why: String

    /// The model answer, shown after a mistake.
    var solution: String {
        switch kind {
        case .choice(_, let options, _): return options[0]
        case .typed(_, _, let accepted, _, _): return accepted[0]
        case .dictation(let fr, _): return fr
        case .order(_, let accepted, _): return accepted[0]
        case .match(let pairs): return pairs.map { "\($0.fr) = \($0.en)" }.joined(separator: ", ")
        }
    }

    /// The complete French sentence to read aloud once the learner has answered.
    var spokenSolution: String? {
        switch kind {
        case .choice(let prompt, let options, let audio):
            if let audio { return audio }
            return prompt.contains("___") ? prompt.fillingGap(with: options[0]) : nil
        case .typed(_, let sentence, let accepted, let audio, _):
            return audio ?? sentence?.fillingGap(with: accepted[0]) ?? accepted[0]
        case .dictation(let fr, _): return fr
        case .order(_, let accepted, _): return accepted[0]
        case .match: return nil
        }
    }

    func withID(_ id: String) -> Exercise {
        var copy = self
        copy.id = id
        return copy
    }
}

/// Multiple choice. Write the right answer first.
func choose(_ prompt: String, _ options: [String], _ why: String = "", audio: String? = nil) -> Exercise {
    Exercise(id: prompt, kind: .choice(prompt: prompt, options: options, audio: audio), why: why)
}

/// Gap-fill. Mark the gap with ___ and separate accepted answers with "|".
/// Use `strict` when the accent is exactly what is being tested.
func fill(_ sentence: String, _ answers: String, _ why: String = "", en: String, strict: Bool = false) -> Exercise {
    Exercise(id: sentence,
             kind: .typed(prompt: en, sentence: sentence, accepted: answers.cells, audio: nil, strict: strict),
             why: why)
}

/// Translate into French. Separate accepted answers with "|".
func say(_ en: String, _ answers: String, _ why: String = "") -> Exercise {
    Exercise(id: en, kind: .typed(prompt: en, sentence: nil, accepted: answers.cells, audio: nil, strict: false), why: why)
}

/// Tap the words into order. Separate other correct orders with "|".
func build(_ en: String, _ answers: String, extra: [String] = [], _ why: String = "") -> Exercise {
    Exercise(id: en, kind: .order(en: en, accepted: answers.cells, extra: extra), why: why)
}

/// Listen and type.
func hear(_ fr: String, _ en: String, _ why: String = "") -> Exercise {
    Exercise(id: fr, kind: .dictation(fr: fr, en: en), why: why)
}

// MARK: - Course

struct Unit: Identifiable, Hashable {
    let number: Int
    let title: String
    let en: String
    let icon: String
    let goals: [String]
    let pages: [Page]
    let words: [Word]
    let reading: Reading
    let exercises: [Exercise]
    var id: String { "u\(number)" }

    init(_ number: Int, _ title: String, _ en: String, icon: String, goals: [String],
         pages: [Page], words: [Word], reading: Reading, exercises: [Exercise]) {
        self.number = number
        self.title = title
        self.en = en
        self.icon = icon
        self.goals = goals
        self.pages = pages
        self.words = words
        var r = reading
        r.questions = reading.questions.enumerated().map { $1.withID("u\(number).r\($0)") }
        self.reading = r
        self.exercises = exercises.enumerated().map { $1.withID("u\(number).e\($0)") }
    }
}

struct Stage: Identifiable, Hashable {
    let number: Int
    let title: String
    let subtitle: String
    let units: [Unit]
    var id: Int { number }
}

/// The five things to do in each unit.
enum Step: String, CaseIterable, Identifiable {
    case lesson, words, reading, exercises, spelling
    var id: String { rawValue }

    var title: String {
        switch self {
        case .lesson: return "Lesson"
        case .words: return "Words"
        case .reading: return "Reading"
        case .exercises: return "Exercises"
        case .spelling: return "Spelling"
        }
    }

    var detail: String {
        switch self {
        case .lesson: return "Grammar explained, with quick checks"
        case .words: return "Listen, flip and remember"
        case .reading: return "Read, listen and answer questions"
        case .exercises: return "Put the grammar to work"
        case .spelling: return "Hear each word and write it, accents included"
        }
    }

    var icon: String {
        switch self {
        case .lesson: return "lightbulb.fill"
        case .words: return "rectangle.on.rectangle.angled"
        case .reading: return "book.fill"
        case .exercises: return "pencil"
        case .spelling: return "character.cursor.ibeam"
        }
    }
}
