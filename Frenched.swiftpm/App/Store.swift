import SwiftUI

/// Holds the learner's progress and saves it on this device.
final class Store: ObservableObject {
    private static let key = "frenched.progress"

    @Published private(set) var data: ProgressData {
        didSet { save() }
    }

    init() {
        if let saved = UserDefaults.standard.data(forKey: Self.key),
           let decoded = try? JSONDecoder().decode(ProgressData.self, from: saved) {
            data = decoded
        } else {
            data = ProgressData()
        }
    }

    private func save() {
        if let encoded = try? JSONEncoder().encode(data) {
            UserDefaults.standard.set(encoded, forKey: Self.key)
        }
    }

    // MARK: Changes

    func answered(_ exercise: Exercise, correct: Bool, points: Int) {
        var copy = data
        if points > 0 { copy.earn(points) }
        if Course.exercisesByID[exercise.id] != nil { copy.record(exercise.id, correct: correct) }
        if exercise.id.hasPrefix("spell.") {
            copy.review(String(exercise.id.dropFirst("spell.".count)), remembered: correct)
        }
        data = copy
    }

    func reviewed(_ word: Word, remembered: Bool) {
        var copy = data
        copy.review(word.id, remembered: remembered)
        copy.earn(1)
        data = copy
    }

    func complete(_ key: String, score: Double? = nil) {
        var copy = data
        if copy.done.insert(key).inserted { copy.earn(10) }
        if let score { copy.best[key] = max(copy.best[key] ?? 0, score) }
        data = copy
    }

    func earn(_ points: Int) { data.earn(points) }
    func setGoal(_ goal: Int) { data.dailyGoal = goal }
    func reset() { data = ProgressData() }

    // MARK: Questions

    var todayXP: Int { data.days[ProgressData.key(Date())] ?? 0 }
    var streak: Int { data.streak() }

    /// Units the learner has started, or the first unit for a beginner.
    var studiedUnits: [Unit] {
        let started = Course.units.filter { data.fraction($0) > 0 }
        return started.isEmpty ? [Course.units[0]] : started
    }

    var dueWords: [Word] {
        words(in: studiedUnits).filter { data.isDue($0.id) }
    }

    func words(in units: [Unit]) -> [Word] {
        var seen = Set<String>()
        return units.flatMap(\.words).filter { seen.insert($0.id).inserted }
    }

    /// The first step that is not finished yet.
    var next: (unit: Unit, step: Step)? {
        for unit in Course.units {
            if let step = Step.allCases.first(where: { !data.isDone(unit, $0) }) { return (unit, step) }
        }
        return nil
    }

    var mistakes: [Exercise] { data.mistakes.compactMap { Course.exercisesByID[$0] } }
}
