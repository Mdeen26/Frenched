import SwiftUI

struct ProgressScreen: View {
    @EnvironmentObject private var store: Store
    @State private var confirmReset = false

    var body: some View {
        NavigationStack {
            List {
                Section("Overview") {
                    LabeledContent("Points", value: "\(store.data.xp)")
                    LabeledContent("Days in a row", value: "\(store.streak)")
                    LabeledContent("Words started", value: "\(store.data.cards.count) of \(Course.words.count)")
                    LabeledContent("Words you know well", value: "\(store.data.cards.values.filter { $0.box >= 4 }.count)")
                }
                Section("This week") { week }
                Section("Daily goal") {
                    Stepper("\(store.data.dailyGoal) points", value: Binding(get: { store.data.dailyGoal }, set: { store.setGoal($0) }), in: 20...200, step: 10)
                }
                ForEach(Course.stages) { stage in
                    Section("Stage \(stage.number): \(stage.title)") {
                        ForEach(stage.units) { unit in
                            HStack {
                                Text("\(unit.number). \(unit.title)".typeset)
                                Spacer()
                                ProgressRing(value: store.data.fraction(unit), color: Theme.color(stage: stage.number), lineWidth: 4)
                                    .frame(width: 24, height: 24)
                            }
                        }
                    }
                }
                Section {
                    Button("Erase all progress", role: .destructive) { confirmReset = true }
                } footer: {
                    Text("For a more natural voice, open Settings, search for Spoken Content, choose Voices, then French, and download an enhanced voice.")
                }
            }
            .navigationTitle("Progress")
            .confirmationDialog("Erase all progress?", isPresented: $confirmReset, titleVisibility: .visible) {
                Button("Erase", role: .destructive) { store.reset() }
            } message: {
                Text("Your points, scores and word reviews will be deleted from this device.")
            }
        }
    }

    private var week: some View {
        HStack {
            ForEach((0..<7).reversed(), id: \.self) { ago in
                let date = Calendar.current.date(byAdding: .day, value: -ago, to: Date()) ?? Date()
                let points = store.data.days[ProgressData.key(date)] ?? 0
                VStack(spacing: 6) {
                    Text(date.formatted(.dateTime.weekday(.narrow))).font(.caption)
                    ZStack {
                        ProgressRing(value: Double(points) / Double(store.data.dailyGoal), color: .indigo, lineWidth: 4)
                        Text("\(points)").font(.caption2).minimumScaleFactor(0.6)
                    }
                    .frame(width: 34, height: 34)
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
}
