import SwiftUI

/// What the learner did with one exercise.
struct Outcome: Equatable {
    let verdict: AnswerChecker.Verdict
    var given: String?
    var isRight: Bool { verdict != .wrong }
}

/// Shows any kind of exercise and, once answered, the feedback for it.
struct ExerciseView: View {
    @EnvironmentObject private var speaker: Speaker
    let exercise: Exercise
    let outcome: Outcome?
    let onAnswer: (Outcome) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            question
                .disabled(outcome != nil)
            if let outcome { FeedbackView(exercise: exercise, outcome: outcome) }
        }
        .sensoryFeedback(trigger: outcome) { _, new in
            guard let new else { return nil }
            return new.isRight ? .success : .error
        }
    }

    @ViewBuilder private var question: some View {
        switch exercise.kind {
        case .choice(let prompt, let options, _):
            ChoiceQuestion(prompt: prompt, options: options, outcome: outcome, onAnswer: finish)
        case .typed(let prompt, let sentence, let accepted, let audio, let strict):
            TypedQuestion(prompt: prompt, sentence: sentence, accepted: accepted, audio: audio,
                          strict: strict, title: typedTitle(sentence, audio), onAnswer: finish)
        case .dictation(let fr, let en):
            TypedQuestion(prompt: en, sentence: nil, accepted: [fr], audio: fr, strict: true,
                          title: "Listen and write", onAnswer: finish)
        case .order(let en, let accepted, let extra):
            OrderQuestion(prompt: en, accepted: accepted, extra: extra, onAnswer: finish)
        case .match(let pairs):
            MatchQuestion(pairs: pairs, onAnswer: finish)
        }
    }

    private func typedTitle(_ sentence: String?, _ audio: String?) -> String {
        if sentence != nil { return "Complete the sentence" }
        return audio == nil ? "Write it in French" : "Listen and write"
    }

    private func finish(_ outcome: Outcome) {
        guard self.outcome == nil else { return }
        if let speech = exercise.spokenSolution { speaker.say(speech) }
        onAnswer(outcome)
    }
}

struct QuestionTitle: View {
    let text: String
    var body: some View {
        Text(text).font(.subheadline.weight(.semibold)).foregroundStyle(.secondary)
    }
}

// MARK: - Feedback

struct FeedbackView: View {
    let exercise: Exercise
    let outcome: Outcome

    private var color: Color {
        switch outcome.verdict {
        case .correct: return .green
        case .accentSlip: return .orange
        case .wrong: return .red
        }
    }

    private var headline: String {
        switch outcome.verdict {
        case .correct: return "Très bien !"
        case .accentSlip: return "Presque ! Check the accents and hyphens."
        case .wrong: return "Not quite"
        }
    }

    private var icon: String {
        switch outcome.verdict {
        case .correct: return "checkmark.circle.fill"
        case .accentSlip: return "exclamationmark.circle.fill"
        case .wrong: return "xmark.circle.fill"
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(headline.typeset, systemImage: icon).font(.headline).foregroundStyle(color)
            if outcome.verdict != .correct {
                if let given = outcome.given, !given.isEmpty {
                    SpellingComparison(typed: given, answer: closestAnswer(to: given))
                } else {
                    RichText(exercise.solution).font(.title3.weight(.semibold))
                }
            }
            if !exercise.why.isEmpty { RichText(exercise.why) }
            if let speech = exercise.spokenSolution {
                HStack {
                    SpeakButton(text: speech)
                    SpeakButton(text: speech, slow: true)
                    Text(speech.typeset).font(.callout).foregroundStyle(.secondary)
                }
            }
        }
        .card(tint: color)
    }

    /// Compare with the accepted answer the learner was probably aiming for.
    private func closestAnswer(to given: String) -> String {
        guard case .typed(_, _, let accepted, _, _) = exercise.kind else { return exercise.solution }
        func missed(_ answer: String) -> Int { SpellingDiff.marks(typed: given, answer: answer).filter { !$0.ok }.count }
        return accepted.min { missed($0) < missed($1) } ?? exercise.solution
    }
}

/// The right answer, with the letters the learner missed underlined in red.
struct SpellingComparison: View {
    let typed: String
    let answer: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("You wrote: \(typed)").foregroundStyle(.secondary)
            marked
                .font(.title3.weight(.semibold))
                .accessibilityLabel("Correct answer: \(answer)")
        }
    }

    private var marked: Text {
        var result = Text(verbatim: "")
        for mark in SpellingDiff.marks(typed: typed, answer: answer.typeset) {
            let letter = Text(verbatim: String(mark.letter))
            result = result + (mark.ok ? letter : letter.foregroundColor(.red).underline())
        }
        return result
    }
}

// MARK: - Multiple choice

struct ChoiceQuestion: View {
    let prompt: String
    let options: [String]
    let outcome: Outcome?
    let onAnswer: (Outcome) -> Void

    @State private var shuffled: [String]
    @State private var picked: String?

    init(prompt: String, options: [String], outcome: Outcome?, onAnswer: @escaping (Outcome) -> Void) {
        self.prompt = prompt
        self.options = options
        self.outcome = outcome
        self.onAnswer = onAnswer
        _shuffled = State(initialValue: options.shuffled())
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            QuestionTitle(text: "Choose the right answer")
            RichText(prompt).font(.title2.weight(.semibold))
            ForEach(shuffled, id: \.self) { option in
                Button { pick(option) } label: {
                    HStack {
                        RichText(option).multilineTextAlignment(.leading)
                        Spacer()
                        if let mark = mark(option) {
                            Image(systemName: mark == .green ? "checkmark.circle.fill" : "xmark.circle.fill").foregroundStyle(mark)
                        }
                    }
                    .foregroundStyle(Color.primary)
                    .card(tint: mark(option))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func mark(_ option: String) -> Color? {
        guard outcome != nil else { return nil }
        if option == options[0] { return .green }
        return option == picked ? .red : nil
    }

    private func pick(_ option: String) {
        picked = option
        onAnswer(Outcome(verdict: option == options[0] ? .correct : .wrong))
    }
}

// MARK: - Typing

struct TypedQuestion: View {
    @EnvironmentObject private var speaker: Speaker
    let prompt: String
    let sentence: String?
    let accepted: [String]
    let audio: String?
    let strict: Bool
    let title: String
    let onAnswer: (Outcome) -> Void

    @State private var answer = ""
    @FocusState private var focused: Bool

    private var isNumber: Bool { Int(accepted[0]) != nil }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            QuestionTitle(text: title)
            if let audio {
                HStack {
                    SpeakButton(text: audio)
                    SpeakButton(text: audio, slow: true)
                }
                .font(.title2)
            }
            if let sentence {
                RichText(sentence).font(.title2.weight(.semibold))
                RichText(prompt).foregroundStyle(.secondary)
            } else {
                RichText(prompt).font(.title2.weight(.semibold))
            }
            TextField(isNumber ? "Type the number" : "Type in French", text: $answer)
                .font(.title3)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(isNumber ? .numbersAndPunctuation : .default)
                .submitLabel(.done)
                .focused($focused)
                .onSubmit(check)
            if !isNumber { AccentBar(text: $answer) }
            HStack {
                Button("I don't know".typeset) { finish(.wrong) }
                    .buttonStyle(.bordered)
                PrimaryButton("Check", action: check)
                    .disabled(answer.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        .onAppear { if let audio { speaker.say(audio) } }
    }

    private func check() {
        guard !answer.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        let verdict = AnswerChecker.check(answer, against: accepted)
        // Where spelling is the point, a missing accent is a mistake.
        finish(strict && verdict == .accentSlip ? .wrong : verdict)
    }

    private func finish(_ verdict: AnswerChecker.Verdict) {
        focused = false
        onAnswer(Outcome(verdict: verdict, given: answer))
    }
}

/// French letters that are slow to find on an English keyboard.
struct AccentBar: View {
    @Binding var text: String
    private let letters = ["é", "è", "ê", "ë", "à", "â", "ç", "î", "ï", "ô", "ù", "û", "œ", "'", "-"]

    var body: some View {
        FlowLayout(spacing: 6) {
            ForEach(letters, id: \.self) { letter in
                Button { text += letter } label: {
                    Text(letter).font(.title3).frame(minWidth: 26, minHeight: 28)
                }
                .buttonStyle(.bordered)
                .accessibilityLabel("Insert \(letter)")
            }
        }
    }
}

// MARK: - Word order

struct OrderQuestion: View {
    struct Tile: Identifiable, Hashable {
        let id: Int
        let word: String
    }

    let prompt: String
    let accepted: [String]
    let onAnswer: (Outcome) -> Void
    @State private var bank: [Tile]
    @State private var chosen: [Tile] = []

    init(prompt: String, accepted: [String], extra: [String], onAnswer: @escaping (Outcome) -> Void) {
        self.prompt = prompt
        self.accepted = accepted
        self.onAnswer = onAnswer
        // Typesetting glues "?" and "!" to the word before, so they stay on one tile.
        let words = accepted[0].typeset.split(separator: " ").map(String.init) + extra.map(\.typeset)
        _bank = State(initialValue: words.enumerated().map { Tile(id: $0, word: $1) }.shuffled())
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            QuestionTitle(text: "Tap the words in the right order")
            RichText(prompt).font(.title2.weight(.semibold))
            FlowLayout { ForEach(chosen) { tile in button(tile) { move(tile, from: &chosen, to: &bank) } } }
                .frame(minHeight: 56, alignment: .topLeading)
                .card()
            FlowLayout { ForEach(bank) { tile in button(tile) { move(tile, from: &bank, to: &chosen) } } }
                .frame(minHeight: 48, alignment: .topLeading)
            PrimaryButton("Check", action: check).disabled(chosen.isEmpty)
        }
    }

    private func button(_ tile: Tile, action: @escaping () -> Void) -> some View {
        Button(action: action) { Text(tile.word).font(.title3) }
            .buttonStyle(.bordered)
    }

    private func move(_ tile: Tile, from: inout [Tile], to: inout [Tile]) {
        from.removeAll { $0.id == tile.id }
        to.append(tile)
    }

    private func check() {
        let answer = chosen.map(\.word).joined(separator: " ")
        let right = accepted.contains { AnswerChecker.normalise($0.typeset) == AnswerChecker.normalise(answer) }
        onAnswer(Outcome(verdict: right ? .correct : .wrong))
    }
}

// MARK: - Matching

struct MatchQuestion: View {
    let pairs: [Pair]
    let onAnswer: (Outcome) -> Void
    @EnvironmentObject private var speaker: Speaker
    @State private var right: [Pair]
    @State private var selected: Pair?
    @State private var matched: Set<Pair> = []
    @State private var wrong: Pair?
    @State private var slips = 0

    init(pairs: [Pair], onAnswer: @escaping (Outcome) -> Void) {
        self.pairs = pairs
        self.onAnswer = onAnswer
        _right = State(initialValue: pairs.shuffled())
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            QuestionTitle(text: "Match the pairs")
            HStack(alignment: .top, spacing: 12) {
                VStack(spacing: 10) {
                    ForEach(pairs, id: \.self) { pair in
                        cell(pair.fr, on: selected == pair, done: matched.contains(pair), bad: false) {
                            speaker.say(pair.fr)
                            selected = pair
                            wrong = nil
                        }
                    }
                }
                VStack(spacing: 10) {
                    ForEach(right, id: \.self) { pair in
                        cell(pair.en, on: false, done: matched.contains(pair), bad: wrong == pair) { choose(pair) }
                    }
                }
            }
        }
    }

    private func cell(_ text: String, on: Bool, done: Bool, bad: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(text.typeset)
                .frame(maxWidth: .infinity, minHeight: 52)
                .foregroundStyle(Color.primary)
                .padding(.horizontal, 6)
                .background((done ? Color.green : bad ? Color.red : on ? Color.indigo : Color.gray).opacity(done || bad || on ? 0.25 : 0.1),
                            in: RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .disabled(done)
    }

    private func choose(_ pair: Pair) {
        guard let current = selected else { return }
        if current == pair {
            matched.insert(pair)
            selected = nil
            wrong = nil
            // One slip is forgiven.
            if matched.count == pairs.count { onAnswer(Outcome(verdict: slips <= 1 ? .correct : .wrong)) }
        } else {
            slips += 1
            wrong = pair
        }
    }
}
