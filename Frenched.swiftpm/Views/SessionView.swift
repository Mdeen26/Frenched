import SwiftUI

/// Runs a list of exercises. Anything answered wrongly comes back once at the end.
struct SessionView: View {
    @EnvironmentObject private var store: Store
    @Environment(\.dismiss) private var dismiss

    let title: String
    let color: Color
    let onFinish: (Double) -> Void

    @State private var queue: [Exercise]
    @State private var position = 0
    @State private var outcome: Outcome?
    @State private var missed: [Exercise] = []
    @State private var finished = false
    // Kept as state: the parent may rebuild this view with a different list while a session is running.
    @State private var total: Int

    init(title: String, color: Color = .indigo, exercises: [Exercise], onFinish: @escaping (Double) -> Void = { _ in }) {
        self.title = title
        self.color = color
        self.onFinish = onFinish
        _total = State(initialValue: exercises.count)
        _queue = State(initialValue: exercises)
    }

    private var score: Double { total == 0 ? 0 : Double(total - missed.count) / Double(total) }

    var body: some View {
        Group {
            if queue.isEmpty {
                ContentUnavailableView("Nothing to practise", systemImage: "checkmark.seal", description: Text("Come back after another lesson."))
            } else if finished {
                results
            } else {
                running
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(title.typeset)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var running: some View {
        VStack(spacing: 0) {
            ProgressView(value: Double(position + (outcome == nil ? 0 : 1)), total: Double(queue.count))
                .tint(color)
                .padding(.horizontal)
                .padding(.top, 8)
            ScrollView {
                ExerciseView(exercise: queue[position], outcome: outcome, onAnswer: answer)
                    .id(position)
                    .padding()
                    .readableWidth()
            }
            .scrollDismissesKeyboard(.interactively)
            if outcome != nil {
                PrimaryButton(position + 1 == queue.count ? "Finish" : "Continue", color: color, action: advance)
                    .keyboardShortcut(.defaultAction)
                    .padding()
                    .readableWidth()
            }
        }
    }

    private var results: some View {
        ScrollView {
            VStack(spacing: 20) {
                ZStack {
                    ProgressRing(value: score, color: color, lineWidth: 12)
                    Text("\(Int((score * 100).rounded()))%").font(.largeTitle.bold())
                }
                .frame(width: 150, height: 150)
                .padding(.top, 24)
                Text((score >= 0.9 ? "Bravo !" : score >= 0.6 ? "Bon travail !" : "Continue, courage !").typeset)
                    .font(.title.bold())
                Text("Right first time: \(total - missed.count) of \(total)").foregroundStyle(.secondary)
                if !missed.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Look at these again").font(.headline)
                        ForEach(missed) { exercise in
                            HStack {
                                RichText(exercise.spokenSolution ?? exercise.solution)
                                Spacer()
                                if let speech = exercise.spokenSolution { SpeakButton(text: speech) }
                            }
                        }
                    }
                    .card()
                }
                PrimaryButton("Done", color: color) { dismiss() }
            }
            .padding()
            .readableWidth()
        }
    }

    private func answer(_ result: Outcome) {
        let exercise = queue[position]
        let firstTry = position < total
        if firstTry && !result.isRight {
            missed.append(exercise)
            queue.append(exercise)
        }
        let points = result.verdict == .correct ? (firstTry ? 5 : 2) : result.verdict == .accentSlip ? 3 : 0
        // The second try is practice: only the first one decides whether it counts as a mistake.
        if firstTry {
            store.answered(exercise, correct: result.isRight, points: points)
        } else {
            store.earn(points)
        }
        outcome = result
    }

    private func advance() {
        outcome = nil
        if position + 1 < queue.count {
            position += 1
        } else {
            onFinish(score)
            finished = true
        }
    }
}
