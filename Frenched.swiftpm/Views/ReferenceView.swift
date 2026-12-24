import SwiftUI

struct ReferenceView: View {
    @State private var query = ""

    /// A lesson page that can be found on its own.
    private struct Topic: Identifiable {
        let unit: Unit
        let index: Int
        var page: Page { unit.pages[index] }
        var id: String { "\(unit.id).\(index)" }
    }

    private let topics = Course.units.flatMap { unit in unit.pages.indices.map { Topic(unit: unit, index: $0) } }

    var body: some View {
        NavigationStack {
            List {
                if query.isEmpty {
                    Section("Tools") {
                        NavigationLink { VerbListView() } label: { Label("Verbs in five tenses", systemImage: "arrow.triangle.2.circlepath") }
                        NavigationLink { SoundsView() } label: { Label("Alphabet and sounds", systemImage: "waveform") }
                        NavigationLink { NumbersView() } label: { Label("Numbers", systemImage: "number") }
                        NavigationLink { WordListView() } label: { Label("All \(Course.words.count) words", systemImage: "character.book.closed.fill") }
                    }
                } else {
                    let words = Course.words.filter { matches($0.fr) || matches($0.en) }
                    if !words.isEmpty { Section("Words") { ForEach(words.prefix(20)) { WordRow(word: $0) } } }
                }
                Section("Grammar") {
                    ForEach(topics.filter { query.isEmpty || matches($0.page.title) || matches($0.unit.en) || matches($0.unit.title) }) { topic in
                        NavigationLink {
                            ScrollView { PageView(page: topic.page, color: Theme.color(unit: topic.unit.number)).padding().readableWidth() }
                                .background(Color(.systemGroupedBackground))
                                .navigationTitle("Unit \(topic.unit.number)")
                                .navigationBarTitleDisplayMode(.inline)
                        } label: {
                            VStack(alignment: .leading) {
                                Text(topic.page.title.typeset)
                                Text("Unit \(topic.unit.number), \(topic.unit.en)").font(.caption).foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .searchable(text: $query, prompt: "Grammar or words")
            .navigationTitle("Reference")
        }
    }

    private func matches(_ text: String) -> Bool { AnswerChecker.bare(text).contains(AnswerChecker.bare(query)) }
}

struct WordListView: View {
    @State private var query = ""
    var body: some View {
        List {
            ForEach(Course.words.filter { query.isEmpty || matches($0) }) { WordRow(word: $0) }
        }
        .searchable(text: $query, prompt: "French or English")
        .navigationTitle("Words")
    }

    private func matches(_ word: Word) -> Bool {
        let q = AnswerChecker.bare(query)
        return AnswerChecker.bare(word.fr).contains(q) || AnswerChecker.bare(word.en).contains(q)
    }
}

struct VerbListView: View {
    @State private var query = ""
    private let groups = ["Irregular", "-er", "-ir", "-re"]

    var body: some View {
        List {
            ForEach(groups, id: \.self) { group in
                let verbs = Verbs.all.filter { $0.group == group && (query.isEmpty || matches($0)) }
                if !verbs.isEmpty {
                    Section(group) {
                        ForEach(verbs) { verb in
                            NavigationLink { VerbView(verb: verb) } label: {
                                HStack {
                                    Text(verb.infinitive.typeset).font(.headline)
                                    Spacer()
                                    Text(verb.en).foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }
            }
        }
        .searchable(text: $query, prompt: "French or English")
        .navigationTitle("Verbs")
    }

    private func matches(_ verb: Verb) -> Bool {
        let q = AnswerChecker.bare(query)
        return AnswerChecker.bare(verb.infinitive).contains(q) || AnswerChecker.bare(verb.en).contains(q)
    }
}

struct VerbView: View {
    @EnvironmentObject private var speaker: Speaker
    let verb: Verb
    @State private var tense = Tense.present

    var body: some View {
        List {
            Section {
                HStack {
                    VStack(alignment: .leading) {
                        Text(verb.infinitive.typeset).font(.largeTitle.bold())
                        Text(verb.en).foregroundStyle(.secondary)
                    }
                    Spacer()
                    SpeakButton(text: verb.infinitive)
                }
                Picker("Tense", selection: $tense) { ForEach(Tense.allCases) { Text($0.rawValue).tag($0) } }
                RichText(tense.use).foregroundStyle(.secondary)
            }
            Section {
                ForEach(0..<6, id: \.self) { person in
                    if let full = verb.full(tense, person) {
                        Button { speaker.say(verb.spoken(tense, person) ?? full) } label: {
                            HStack {
                                Text(Verb.labels[person]).font(.callout).foregroundStyle(.secondary).frame(width: 110, alignment: .leading)
                                Text(full.typeset).font(.title3.weight(.semibold))
                                Spacer()
                                Image(systemName: "speaker.wave.2").foregroundStyle(.indigo)
                            }
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                    }
                }
                if tense == .imperative && verb.full(.imperative, 1) == nil {
                    Text("This verb has no imperative in everyday use.").foregroundStyle(.secondary)
                }
            } footer: {
                if tense == .perfect && verb.usesEtre {
                    Text("Uses être. Letters in brackets are added for a woman or for several people.")
                }
            }
        }
        .navigationTitle(verb.infinitive.typeset)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct SoundsView: View {
    @EnvironmentObject private var speaker: Speaker

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("The alphabet").font(.title2.bold())
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 84), spacing: 10)], spacing: 10) {
                    ForEach(Sounds.alphabet, id: \.letter) { item in
                        Button { speaker.say(item.letter) } label: {
                            VStack {
                                Text(item.letter).font(.title.bold())
                                Text(item.name).font(.caption).foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity, minHeight: 68)
                            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)
                    }
                }
                Text("Spelling and sound").font(.title2.bold())
                ForEach(Sounds.teams) { team in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(team.spelling).font(.headline)
                        RichText(team.hint).foregroundStyle(.secondary)
                        FlowLayout {
                            ForEach(team.examples, id: \.self) { word in
                                Button(word) { speaker.say(word) }.buttonStyle(.bordered)
                            }
                        }
                    }
                    .card()
                }
            }
            .padding()
            .readableWidth()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Sounds")
        .navigationBarTitleDisplayMode(.inline)
    }
}
