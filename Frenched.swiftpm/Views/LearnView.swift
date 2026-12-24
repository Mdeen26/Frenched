import SwiftUI

enum Route: Hashable {
    case unit(Int)
    case step(Int, Step)
}

struct LearnView: View {
    @EnvironmentObject private var store: Store

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    today
                    ForEach(Course.stages) { stage in stageSection(stage) }
                }
                .padding()
                .readableWidth(1000)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Bonjour !".typeset)
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .unit(let number): UnitView(unit: Course.units[number - 1])
                case .step(let number, let step): StepView(unit: Course.units[number - 1], step: step)
                }
            }
        }
    }

    private var today: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 16) {
                ZStack {
                    ProgressRing(value: Double(store.todayXP) / Double(store.data.dailyGoal), color: .indigo, lineWidth: 8)
                    Text("\(store.todayXP)").font(.headline)
                }
                .frame(width: 64, height: 64)
                VStack(alignment: .leading, spacing: 4) {
                    Text("Today: \(store.todayXP) of \(store.data.dailyGoal) points").font(.headline)
                    Label(store.streak == 1 ? "1 day in a row" : "\(store.streak) days in a row", systemImage: "flame.fill")
                        .foregroundStyle(store.streak > 0 ? Color.orange : Color.secondary)
                }
            }
            if let next = store.next {
                NavigationLink(value: Route.step(next.unit.number, next.step)) {
                    HStack {
                        Image(systemName: next.step.icon).font(.title2)
                        VStack(alignment: .leading) {
                            Text("Continue").font(.caption.weight(.semibold))
                            Text("Unit \(next.unit.number), \(next.step.title): \(next.unit.title)".typeset).font(.headline)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color.indigo, in: RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.plain)
            } else {
                Text("You have finished the whole course. Félicitations ! Keep your French alive in Practice and Read.".typeset)
            }
        }
        .card()
    }

    private func stageSection(_ stage: Stage) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Stage \(stage.number): \(stage.title)").font(.title2.bold())
            Text(stage.subtitle).foregroundStyle(.secondary)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 290), spacing: 12)], spacing: 12) {
                ForEach(stage.units) { unit in
                    NavigationLink(value: Route.unit(unit.number)) { UnitCard(unit: unit, color: Theme.color(stage: stage.number)) }
                        .buttonStyle(.plain)
                }
            }
        }
    }
}

struct UnitCard: View {
    @EnvironmentObject private var store: Store
    let unit: Unit
    let color: Color

    var body: some View {
        let fraction = store.data.fraction(unit)
        HStack(spacing: 14) {
            ZStack {
                ProgressRing(value: fraction, color: color)
                Image(systemName: fraction == 1 ? "checkmark" : unit.icon).foregroundStyle(color)
            }
            .frame(width: 52, height: 52)
            VStack(alignment: .leading, spacing: 2) {
                Text("Unit \(unit.number)").font(.caption.weight(.semibold)).foregroundStyle(color)
                Text(unit.title.typeset).font(.headline)
                Text(unit.en).font(.subheadline).foregroundStyle(.secondary)
            }
            .multilineTextAlignment(.leading)
        }
        .card()
    }
}

struct UnitView: View {
    @EnvironmentObject private var store: Store
    let unit: Unit

    var body: some View {
        let color = Theme.color(unit: unit.number)
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(unit.en).font(.title3).foregroundStyle(.secondary)
                VStack(alignment: .leading, spacing: 8) {
                    Text("In this unit you will").font(.headline)
                    ForEach(unit.goals, id: \.self) { goal in Label(goal, systemImage: "target") }
                }
                .card(tint: color)
                ForEach(Step.allCases) { step in
                    NavigationLink(value: Route.step(unit.number, step)) { row(step, color) }
                        .buttonStyle(.plain)
                }
            }
            .padding()
            .readableWidth()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(unit.title.typeset)
    }

    private func row(_ step: Step, _ color: Color) -> some View {
        let key = "\(unit.id).\(step.rawValue)"
        return HStack(spacing: 14) {
            Image(systemName: step.icon).font(.title2).foregroundStyle(color).frame(width: 36)
            VStack(alignment: .leading, spacing: 2) {
                Text(step.title).font(.headline)
                Text(step.detail).font(.subheadline).foregroundStyle(.secondary)
                if let best = store.data.best[key] {
                    Text("Best score: \(Int((best * 100).rounded()))%").font(.caption).foregroundStyle(color)
                }
            }
            Spacer()
            Image(systemName: store.data.isDone(unit, step) ? "checkmark.circle.fill" : "chevron.right")
                .foregroundStyle(store.data.isDone(unit, step) ? Color.green : Color.secondary)
                .accessibilityLabel(store.data.isDone(unit, step) ? "Finished" : "Open")
        }
        .card()
    }
}

struct StepView: View {
    @EnvironmentObject private var store: Store
    let unit: Unit
    let step: Step

    var body: some View {
        let color = Theme.color(unit: unit.number)
        switch step {
        case .lesson:
            LessonView(title: unit.title, pages: unit.pages, color: color) { finish(nil) }
        case .words:
            WordsView(unit: unit, color: color) { finish(nil) }
        case .reading:
            ReadingView(reading: unit.reading, color: color) { finish($0) }
        case .exercises:
            SessionView(title: "Exercises", color: color, exercises: exercises) { finish($0) }
        case .spelling:
            SessionView(title: "Spelling", color: color, exercises: Generators.spelling(unit.words)) { finish($0) }
        }
    }

    private var exercises: [Exercise] {
        unit.exercises + [Generators.matching(unit.words)].compactMap { $0 }
    }

    private func finish(_ score: Double?) {
        store.complete("\(unit.id).\(step.rawValue)", score: score)
    }
}
