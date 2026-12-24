import SwiftUI

struct LessonView: View {
    @EnvironmentObject private var store: Store
    @Environment(\.dismiss) private var dismiss
    let title: String
    let pages: [Page]
    let color: Color
    let onFinish: () -> Void

    @State private var index = 0
    @State private var outcomes: [Int: Outcome] = [:]

    var body: some View {
        VStack(spacing: 0) {
            ProgressView(value: Double(index + 1), total: Double(pages.count)).tint(color).padding(.horizontal).padding(.top, 8)
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    PageView(page: pages[index], color: color)
                    if let check = pages[index].check {
                        Divider()
                        Text("Quick check").font(.title3.bold())
                        ExerciseView(exercise: check, outcome: outcomes[index]) { result in
                            outcomes[index] = result
                            if result.isRight { store.earn(2) }
                        }
                    }
                }
                .padding()
                .readableWidth()
            }
            .id(index)
            .scrollDismissesKeyboard(.interactively)
            HStack {
                if index > 0 {
                    Button("Back") { index -= 1 }.buttonStyle(.bordered).controlSize(.large)
                }
                PrimaryButton(index + 1 == pages.count ? "Finish lesson" : "Next", color: color) {
                    if index + 1 < pages.count {
                        index += 1
                    } else {
                        onFinish()
                        dismiss()
                    }
                }
            }
            .padding()
            .readableWidth()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(title.typeset)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct PageView: View {
    let page: Page
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(page.title.typeset).font(.title.bold())
            ForEach(Array(page.blocks.enumerated()), id: \.offset) { _, block in BlockView(block: block, color: color) }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct BlockView: View {
    let block: Block
    let color: Color

    var body: some View {
        switch block {
        case .text(let text):
            RichText(text).font(.body).lineSpacing(4)
        case .table(let table):
            TableView(table: table, color: color)
        case .examples(let examples):
            VStack(alignment: .leading, spacing: 4) {
                ForEach(examples, id: \.self) { ExampleRow(example: $0) }
            }
            .card()
        case .tip(let text):
            callout(text, "Tip", "lightbulb.fill", .green)
        case .warning(let text):
            callout(text, "Watch out", "exclamationmark.triangle.fill", .orange)
        }
    }

    private func callout(_ text: String, _ title: String, _ icon: String, _ tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Label(title, systemImage: icon).font(.subheadline.bold()).foregroundStyle(tint)
            RichText(text)
        }
        .card(tint: tint)
    }
}

struct ExampleRow: View {
    @EnvironmentObject private var speaker: Speaker
    let example: Example

    var body: some View {
        Button { speaker.say(example.fr) } label: {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "speaker.wave.2").foregroundStyle(.indigo).padding(.top, 3)
                VStack(alignment: .leading, spacing: 2) {
                    Text(example.fr.typeset).font(.body.weight(.semibold))
                    Text(example.en.typeset).font(.callout).foregroundStyle(.secondary)
                }
                Spacer(minLength: 0)
            }
            .multilineTextAlignment(.leading)
            .padding(.vertical, 6)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityHint("Reads the French aloud")
    }
}

struct TableView: View {
    @EnvironmentObject private var speaker: Speaker
    let table: LessonTable
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            row(table.headers, header: true)
            ForEach(Array(table.rows.enumerated()), id: \.offset) { _, cells in
                Divider()
                if table.spoken.isEmpty {
                    row(cells, header: false)
                } else {
                    Button { speaker.say(table.speech(for: cells)) } label: { row(cells, header: false) }
                        .buttonStyle(.plain)
                        .accessibilityHint("Reads the French aloud")
                }
            }
            if !table.spoken.isEmpty {
                Label("Tap a row to hear it", systemImage: "speaker.wave.2").font(.caption).foregroundStyle(.secondary).padding(.top, 8)
            }
        }
        .card()
    }

    private func row(_ cells: [String], header: Bool) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            ForEach(Array(cells.enumerated()), id: \.offset) { column, cell in
                RichText(cell)
                    .font(header ? .caption.bold() : table.spoken.contains(column) ? .body.weight(.semibold) : .callout)
                    .foregroundStyle(header ? color : Color.primary)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(.vertical, 9)
        .contentShape(Rectangle())
    }
}
