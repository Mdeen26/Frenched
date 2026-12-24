import SwiftUI

struct WordRow: View {
    let word: Word
    var body: some View {
        HStack(spacing: 8) {
            SpeakButton(text: word.fr)
            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text(word.fr.typeset).font(.headline)
                    if let gender = word.gender { GenderBadge(gender: gender) }
                }
                Text(word.en).foregroundStyle(.secondary)
                if let note = word.note { Text(note).font(.caption).foregroundStyle(.secondary) }
            }
            Spacer(minLength: 0)
        }
    }
}

struct WordsView: View {
    enum Mode: String, CaseIterable { case list = "List", cards = "Cards" }

    let unit: Unit
    let color: Color
    let onFinish: () -> Void
    @State private var mode = Mode.list

    var body: some View {
        VStack(spacing: 0) {
            Picker("View", selection: $mode) {
                ForEach(Mode.allCases, id: \.self) { Text($0.rawValue).tag($0) }
            }
            .pickerStyle(.segmented)
            .padding()
            .readableWidth()
            if mode == .list {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Learn each noun together with its article. Tap to listen, then switch to Cards to test yourself.")
                            .foregroundStyle(.secondary)
                        ForEach(unit.words) { WordRow(word: $0) }
                        PrimaryButton("Test yourself with cards", color: color) { mode = .cards }
                    }
                    .padding()
                    .readableWidth()
                }
            } else {
                FlashcardDeck(words: unit.words.shuffled(), color: color, onFinish: onFinish)
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Words")
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// Flashcards with spaced repetition. A forgotten card returns until it is known.
struct FlashcardDeck: View {
    @EnvironmentObject private var store: Store
    @EnvironmentObject private var speaker: Speaker
    @Environment(\.dismiss) private var dismiss
    let color: Color
    let onFinish: () -> Void

    @State private var queue: [Word]
    @State private var flipped = false
    @State private var frenchFirst = true
    @State private var seen: Set<String> = []
    @State private var total: Int

    init(words: [Word], color: Color, onFinish: @escaping () -> Void = {}) {
        self.color = color
        self.onFinish = onFinish
        _total = State(initialValue: words.count)
        _queue = State(initialValue: words)
    }

    var body: some View {
        if let word = queue.first {
            VStack(spacing: 20) {
                ProgressView(value: Double(total - queue.count), total: Double(max(total, 1))).tint(color)
                Toggle("Show French first", isOn: $frenchFirst)
                card(word)
                if flipped {
                    HStack {
                        Button { grade(word, false) } label: { gradeLabel("Again", "arrow.counterclockwise") }.tint(.red)
                        Button { grade(word, true) } label: { gradeLabel("I knew it", "checkmark") }.tint(.green)
                    }
                    .buttonStyle(.borderedProminent)
                } else {
                    PrimaryButton("Turn the card", color: color) { flip(word) }
                }
            }
            .padding()
            .readableWidth(560)
            .frame(maxHeight: .infinity, alignment: .top)
        } else {
            VStack(spacing: 20) {
                Image(systemName: "checkmark.seal.fill").font(.system(size: 64)).foregroundStyle(color)
                Text((total == 0 ? "No cards are due" : "All cards done. Bravo !").typeset).font(.title2.bold())
                Text("Words you know come back after 1, 3, 7, 16 and 35 days in Practice.")
                    .foregroundStyle(.secondary).multilineTextAlignment(.center)
                PrimaryButton("Done", color: color) { dismiss() }
            }
            .padding()
            .readableWidth(560)
            .frame(maxHeight: .infinity)
        }
    }

    private func gradeLabel(_ title: String, _ icon: String) -> some View {
        Label(title, systemImage: icon).font(.headline).frame(maxWidth: .infinity).padding(.vertical, 6)
    }

    private func card(_ word: Word) -> some View {
        VStack(spacing: 12) {
            if flipped == frenchFirst {
                Text(word.en).font(.largeTitle.bold())
            } else {
                Text(word.fr.typeset).font(.largeTitle.bold())
                HStack {
                    if let gender = word.gender { GenderBadge(gender: gender) }
                    SpeakButton(text: word.fr)
                }
            }
            if flipped {
                Text(frenchFirst ? word.fr.typeset : word.en).foregroundStyle(.secondary)
                if let note = word.note { Text(note).font(.callout).foregroundStyle(.secondary) }
            }
        }
        .multilineTextAlignment(.center)
        .minimumScaleFactor(0.5)
        .id(flipped)
        .transition(.opacity)
        .padding()
        .frame(maxWidth: .infinity, minHeight: 240)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 24))
        .onTapGesture { flip(word) }
        .accessibilityAddTraits(.isButton)
    }

    private func flip(_ word: Word) {
        withAnimation(.easeInOut(duration: 0.2)) { flipped.toggle() }
        if flipped { speaker.say(word.fr) }
    }

    private func grade(_ word: Word, _ known: Bool) {
        // Only the first try counts for the schedule; later tries are extra practice.
        if seen.insert(word.id).inserted { store.reviewed(word, remembered: known) }
        flipped = false
        queue.removeFirst()
        if !known { queue.insert(word, at: min(4, queue.count)) }
        if queue.isEmpty { onFinish() }
    }
}
