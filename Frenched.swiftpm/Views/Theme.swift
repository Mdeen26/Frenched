import SwiftUI

enum Theme {
    static func color(stage: Int) -> Color {
        switch stage {
        case 1: return .indigo
        case 2: return .teal
        case 3: return .orange
        default: return .pink
        }
    }

    static func color(unit: Int) -> Color {
        color(stage: Course.stages.first { $0.units.contains { $0.number == unit } }?.number ?? 1)
    }

    static func color(_ gender: Gender) -> Color { gender == .m ? .blue : .red }
}

/// Text with **bold** and *italic*, set with French typography.
struct RichText: View {
    let source: String
    init(_ source: String) { self.source = source }

    var body: some View {
        Text(Self.attributed(source))
    }

    static func attributed(_ source: String) -> AttributedString {
        let options = AttributedString.MarkdownParsingOptions(interpretedSyntax: .inlineOnlyPreservingWhitespace)
        return (try? AttributedString(markdown: source.typeset, options: options)) ?? AttributedString(source.typeset)
    }
}

struct Card: ViewModifier {
    var tint: Color?
    func body(content: Content) -> some View {
        content
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(tint.map { $0.opacity(0.12) } ?? Color(.secondarySystemGroupedBackground),
                        in: RoundedRectangle(cornerRadius: 16))
    }
}

extension View {
    func card(tint: Color? = nil) -> some View { modifier(Card(tint: tint)) }

    /// Comfortable line length on iPad, full width on iPhone.
    func readableWidth(_ width: CGFloat = 720) -> some View {
        frame(maxWidth: width).frame(maxWidth: .infinity)
    }
}

struct SpeakButton: View {
    @EnvironmentObject private var speaker: Speaker
    let text: String
    var slow = false

    var body: some View {
        Button {
            speaker.say(text, slow: slow)
        } label: {
            Image(systemName: slow ? "tortoise.fill" : "speaker.wave.2.fill")
                .frame(width: 44, height: 44)
        }
        .buttonStyle(.borderless)
        .accessibilityLabel(slow ? "Listen slowly" : "Listen")
    }
}

struct GenderBadge: View {
    let gender: Gender
    var body: some View {
        Text(gender == .m ? "m." : "f.")
            .font(.caption.bold())
            .padding(.horizontal, 8).padding(.vertical, 3)
            .foregroundStyle(Theme.color(gender))
            .background(Theme.color(gender).opacity(0.15), in: Capsule())
            .accessibilityLabel(gender.label)
    }
}

struct ProgressRing: View {
    let value: Double
    let color: Color
    var lineWidth: CGFloat = 6

    var body: some View {
        ZStack {
            Circle().stroke(color.opacity(0.2), lineWidth: lineWidth)
            Circle().trim(from: 0, to: min(max(value, 0), 1))
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
        }
        .animation(.easeOut, value: value)
        .accessibilityElement()
        .accessibilityLabel("\(Int(value * 100)) percent complete")
    }
}

struct PrimaryButton: View {
    let title: String
    var color: Color = .indigo
    let action: () -> Void

    init(_ title: String, color: Color = .indigo, action: @escaping () -> Void) {
        self.title = title
        self.color = color
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            Text(title).font(.headline).frame(maxWidth: .infinity).padding(.vertical, 6)
        }
        .buttonStyle(.borderedProminent)
        .tint(color)
    }
}

/// Places items in rows and wraps, like words in a paragraph.
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let frames = arrange(width: proposal.width ?? .infinity, subviews)
        let content = frames.map(\.maxX).max() ?? 0
        let width = proposal.width.flatMap { $0.isFinite ? $0 : nil } ?? content
        return CGSize(width: width, height: frames.map(\.maxY).max() ?? 0)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (index, frame) in arrange(width: bounds.width, subviews).enumerated() {
            subviews[index].place(at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                                  proposal: ProposedViewSize(frame.size))
        }
    }

    private func arrange(width: CGFloat, _ subviews: Subviews) -> [CGRect] {
        var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0
        var frames: [CGRect] = []
        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x > 0 && x + size.width > width {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            frames.append(CGRect(x: x, y: y, width: size.width, height: size.height))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
        return frames
    }
}
