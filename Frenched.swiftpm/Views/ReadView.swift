import SwiftUI

struct ReadView: View {
    @EnvironmentObject private var store: Store

    var body: some View {
        NavigationStack {
            List {
                Section("Stories") {
                    ForEach(Stories.all) { story in
                        NavigationLink {
                            ReadingView(reading: story.reading, color: .indigo) { store.complete("story.\(story.id)", score: $0) }
                        } label: {
                            row(story.reading, story.level, story.icon, .indigo, done: store.data.done.contains("story.\(story.id)"))
                        }
                    }
                }
                Section("Dialogues and texts from the units") {
                    ForEach(Course.units) { unit in
                        NavigationLink {
                            ReadingView(reading: unit.reading, color: Theme.color(unit: unit.number)) {
                                store.complete("\(unit.id).\(Step.reading.rawValue)", score: $0)
                            }
                        } label: {
                            row(unit.reading, "Unit \(unit.number)", unit.icon, Theme.color(unit: unit.number), done: store.data.isDone(unit, .reading))
                        }
                    }
                }
            }
            .navigationTitle("Read")
        }
    }

    private func row(_ reading: Reading, _ level: String, _ icon: String, _ color: Color, done: Bool) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon).font(.title3).foregroundStyle(color).frame(width: 34)
            VStack(alignment: .leading, spacing: 2) {
                Text(reading.title.typeset).font(.headline)
                Text(level).font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer()
            if done { Image(systemName: "checkmark.circle.fill").foregroundStyle(.green).accessibilityLabel("Finished") }
        }
        .padding(.vertical, 4)
    }
}

/// A text to read and hear. Tap a line for its translation. Questions follow below, so the text stays in reach.
struct ReadingView: View {
    @EnvironmentObject private var store: Store
    @EnvironmentObject private var speaker: Speaker
    let reading: Reading
    let color: Color
    let onFinish: (Double) -> Void

    @State private var open: Set<Int> = []
    @State private var showAll = false
    @State private var outcomes: [String: Outcome] = [:]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text(reading.title.typeset).font(.largeTitle.bold())
                Text(reading.intro).foregroundStyle(.secondary)
                HStack {
                    Button {
                        if speaker.currentLine == nil { speaker.sayAll(reading.lines.map(\.fr)) } else { speaker.stop() }
                    } label: {
                        Label(speaker.currentLine == nil ? "Listen to all" : "Stop", systemImage: speaker.currentLine == nil ? "play.fill" : "stop.fill")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(color)
                    Toggle("Show English", isOn: $showAll).toggleStyle(.button)
                }
                Text("Read first without help. Tap a line to hear it and see the translation.").font(.callout).foregroundStyle(.secondary)
                VStack(alignment: .leading, spacing: 6) {
                    ForEach(Array(reading.lines.enumerated()), id: \.offset) { index, line in lineView(index, line) }
                }
                .card()
                Text("Questions").font(.title2.bold())
                ForEach(reading.questions) { question in
                    ExerciseView(exercise: question, outcome: outcomes[question.id]) { answer(question, $0) }
                    Divider()
                }
                if outcomes.count == reading.questions.count {
                    let right = outcomes.values.filter(\.isRight).count
                    Label("Finished: \(right) of \(reading.questions.count) right", systemImage: "checkmark.seal.fill")
                        .font(.headline)
                        .card(tint: .green)
                }
            }
            .padding()
            .readableWidth()
        }
        .scrollDismissesKeyboard(.interactively)
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Reading")
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear { speaker.stop() }
    }

    private func lineView(_ index: Int, _ line: ReadingLine) -> some View {
        Button {
            if open.contains(index) { open.remove(index) } else {
                open.insert(index)
                speaker.say(line.fr)
            }
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                if !line.speaker.isEmpty { Text(line.speaker).font(.caption.bold()).foregroundStyle(color) }
                Text(line.fr.typeset).font(.system(.title3, design: .serif)).lineSpacing(4)
                if showAll || open.contains(index) { Text(line.en.typeset).font(.callout).foregroundStyle(.secondary) }
            }
            .multilineTextAlignment(.leading)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(8)
            .background(speaker.currentLine == index ? color.opacity(0.18) : Color.clear, in: RoundedRectangle(cornerRadius: 10))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityHint("Reads the line and shows the translation")
    }

    private func answer(_ question: Exercise, _ result: Outcome) {
        outcomes[question.id] = result
        store.answered(question, correct: result.isRight, points: result.isRight ? 5 : 0)
        if outcomes.count == reading.questions.count {
            onFinish(Double(outcomes.values.filter(\.isRight).count) / Double(reading.questions.count))
        }
    }
}
