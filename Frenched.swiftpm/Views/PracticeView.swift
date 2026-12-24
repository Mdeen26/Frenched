import SwiftUI

struct PracticeView: View {
    @EnvironmentObject private var store: Store
    @AppStorage("practiceEverything") private var everything = false

    private var units: [Unit] { everything ? Course.units : store.studiedUnits }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Picker("Use words from", selection: $everything) {
                        Text("Units I've started".typeset).tag(false)
                        Text("Whole course").tag(true)
                    }
                    .pickerStyle(.segmented)
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 290), spacing: 12)], spacing: 12) {
                        link("Flashcards", "\(due.count) words to review", "rectangle.on.rectangle.angled", .indigo) {
                            FlashcardDeck(words: Array(due.shuffled().prefix(20)), color: .indigo)
                                .background(Color(.systemGroupedBackground)).navigationTitle("Flashcards")
                        }
                        link("Spelling bee", "Hear a word, write it with its accents", "character.cursor.ibeam", .orange) {
                            SessionView(title: "Spelling bee", color: .orange, exercises: Generators.spelling(store.words(in: units)))
                        }
                        link("Dictation", "Write whole sentences by ear", "ear.fill", .teal) {
                            SessionView(title: "Dictation", color: .teal, exercises: Generators.dictation(units))
                        }
                        link("Verb workout", "Conjugate in five tenses", "arrow.triangle.2.circlepath", .pink) { VerbWorkoutView() }
                        link("Sentence builder", "Put words in the right order", "text.word.spacing", .blue) {
                            SessionView(title: "Sentence builder", color: .blue, exercises: Generators.sentences(units))
                        }
                        link("Le or la?", "Swipe nouns by gender", "arrow.left.arrow.right", .purple) {
                            GenderGame(words: store.words(in: units))
                        }
                        link("Numbers", "Hear, read and write numbers", "number", .green) { NumbersView() }
                        link("Matching", "Pair French with English", "square.grid.2x2.fill", .brown) {
                            SessionView(title: "Matching", color: .brown, exercises: (0..<4).compactMap { _ in Generators.matching(store.words(in: units)) })
                        }
                        link("Fix my mistakes", store.mistakes.isEmpty ? "Nothing to fix" : "\(store.mistakes.count) exercises to try again", "bandage.fill", .red) {
                            SessionView(title: "Fix my mistakes", color: .red, exercises: Array(store.mistakes.shuffled().prefix(12)))
                        }
                    }
                }
                .padding()
                .readableWidth(1000)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Practice")
        }
    }

    private var due: [Word] { store.words(in: units).filter { store.data.isDue($0.id) } }

    private func link<Destination: View>(_ title: String, _ detail: String, _ icon: String, _ color: Color,
                                         @ViewBuilder destination: @escaping () -> Destination) -> some View {
        NavigationLink {
            LazyDestination(content: destination)
        } label: {
            HStack(spacing: 14) {
                Image(systemName: icon).font(.title2).foregroundStyle(color).frame(width: 40)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title).font(.headline)
                    Text(detail).font(.subheadline).foregroundStyle(.secondary)
                }
                .multilineTextAlignment(.leading)
            }
            .card()
        }
        .buttonStyle(.plain)
    }
}

/// Builds a practice session when it is opened, not every time the link to it is drawn.
struct LazyDestination<Content: View>: View {
    let content: () -> Content
    var body: some View { content() }
}

// MARK: - Verbs

struct VerbWorkoutView: View {
    @State private var tenses: Set<Tense> = [.present]
    @State private var group = "All"
    @State private var exercises: [Exercise] = []
    @State private var running = false
    private let groups = ["All", "-er", "-ir", "-re", "Irregular"]

    var body: some View {
        Form {
            Section("Tenses") {
                ForEach(Tense.allCases) { tense in
                    Toggle(isOn: binding(tense)) {
                        VStack(alignment: .leading) {
                            Text(tense.rawValue)
                            RichText(tense.use).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
            }
            Section("Verbs") {
                Picker("Family", selection: $group) { ForEach(groups, id: \.self) { Text($0).tag($0) } }
            }
            Section {
                PrimaryButton("Start", color: .pink) {
                    let verbs = Verbs.all.filter { group == "All" || $0.group == group }
                    exercises = Generators.conjugation(verbs, tenses: Array(tenses))
                    running = true
                }
                .disabled(tenses.isEmpty)
            } footer: {
                Text("Type the verb, with or without its pronoun.")
            }
        }
        .navigationTitle("Verb workout")
        .navigationDestination(isPresented: $running) {
            SessionView(title: "Verb workout", color: .pink, exercises: exercises)
        }
    }

    private func binding(_ tense: Tense) -> Binding<Bool> {
        Binding(get: { tenses.contains(tense) },
                set: { on in if on { tenses.insert(tense) } else { tenses.remove(tense) } })
    }
}

// MARK: - Gender game

struct GenderGame: View {
    @EnvironmentObject private var store: Store
    @EnvironmentObject private var speaker: Speaker
    @Environment(\.dismiss) private var dismiss
    @State private var queue: [Word]
    @State private var drag: CGFloat = 0
    @State private var guess: Gender?
    @State private var right = 0
    @State private var asked = 0

    init(words: [Word]) {
        // These can be either gender, depending on the person.
        let either = ["un enfant", "un professeur"]
        _queue = State(initialValue: Array(words.filter { $0.gender != nil && !either.contains($0.fr) }.shuffled().prefix(15)))
    }

    var body: some View {
        VStack(spacing: 24) {
            if let word = queue.first, let gender = word.gender {
                Text("\(right) right out of \(asked)").foregroundStyle(.secondary)
                Spacer()
                VStack(spacing: 12) {
                    Text((guess == nil ? word.bare : word.fr).typeset).font(.largeTitle.bold())
                    Text(word.en).foregroundStyle(.secondary)
                    if let guess {
                        Label(guess == gender ? "Yes, \(gender.label)" : "No, it's \(gender.label)".typeset,
                              systemImage: guess == gender ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .font(.headline)
                            .foregroundStyle(guess == gender ? Color.green : Color.red)
                        SpeakButton(text: word.fr)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, minHeight: 230)
                .background(cardColor, in: RoundedRectangle(cornerRadius: 24))
                .offset(x: drag)
                .rotationEffect(.degrees(Double(drag) / 25))
                .gesture(
                    DragGesture()
                        .onChanged { if guess == nil { drag = $0.translation.width } }
                        .onEnded { value in
                            let x = value.translation.width
                            withAnimation(.spring) { drag = 0 }
                            if guess == nil && abs(x) > 80 { answer(x < 0 ? .m : .f, word) }
                        }
                )
                if guess == nil {
                    HStack {
                        PrimaryButton("← masculine", color: Theme.color(.m)) { answer(.m, word) }
                        PrimaryButton("feminine →", color: Theme.color(.f)) { answer(.f, word) }
                    }
                } else {
                    PrimaryButton("Next", color: .purple) { guess = nil; queue.removeFirst() }
                }
                Spacer()
            } else {
                Image(systemName: "checkmark.seal.fill").font(.system(size: 64)).foregroundStyle(.purple)
                Text("\(right) right out of \(asked)").font(.title2.bold())
                Text("Word endings give useful clues. See « Clues in the ending » in Unit 4.".typeset)
                    .foregroundStyle(.secondary).multilineTextAlignment(.center)
                PrimaryButton("Done", color: .purple) { dismiss() }
            }
        }
        .padding()
        .readableWidth(560)
        .frame(maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Le or la?")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var cardColor: Color {
        if drag < -20 { return Theme.color(.m).opacity(0.25) }
        if drag > 20 { return Theme.color(.f).opacity(0.25) }
        return Color(.secondarySystemGroupedBackground)
    }

    private func answer(_ gender: Gender, _ word: Word) {
        guess = gender
        asked += 1
        if gender == word.gender {
            right += 1
            store.earn(2)
        }
        speaker.say(word.fr)
    }
}

// MARK: - Numbers

struct NumbersView: View {
    enum Level: String, CaseIterable, Identifiable {
        case easy = "0 to 20", medium = "20 to 69", hard = "70 to 100", big = "100 to 9999"
        var id: String { rawValue }
        var range: ClosedRange<Int> {
            switch self {
            case .easy: return 0...20
            case .medium: return 20...69
            case .hard: return 70...100
            case .big: return 100...9999
            }
        }
    }

    @State private var number = 80
    @State private var exercises: [Exercise] = []
    @State private var running = false

    var body: some View {
        Form {
            Section("Explore") {
                TextField("Number", value: $number, format: .number.grouping(.never))
                    .font(.largeTitle.bold())
                    .keyboardType(.numberPad)
                    .onChange(of: number) { _, new in number = min(max(new, 0), 9999) }
                Stepper("Change by one", value: $number, in: 0...9999)
                HStack {
                    Text(FrenchNumber.words(number)).font(.title3.weight(.semibold))
                    Spacer()
                    SpeakButton(text: FrenchNumber.words(number))
                }
                if !FrenchNumber.explanation(number).isEmpty { RichText(FrenchNumber.explanation(number)).foregroundStyle(.secondary) }
            }
            Section("Practise") {
                ForEach(Level.allCases) { level in
                    Button(level.rawValue) {
                        exercises = Generators.numbers(in: level.range)
                        running = true
                    }
                }
            }
        }
        .navigationTitle("Numbers")
        .navigationDestination(isPresented: $running) {
            SessionView(title: "Numbers", color: .green, exercises: exercises)
        }
    }
}
