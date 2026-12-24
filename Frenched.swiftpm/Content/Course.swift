import Foundation

enum Course {
    static let stages: [Stage] = [
        Stage(number: 1, title: "Premiers pas", subtitle: "Sounds, spelling and first sentences", units: Stage1.units),
        Stage(number: 2, title: "La vie quotidienne", subtitle: "Questions, family, town and food", units: Stage2.units),
        Stage(number: 3, title: "Au jour le jour", subtitle: "Time, home, travel and all verb families", units: Stage3.units),
        Stage(number: 4, title: "Raconter", subtitle: "Past, future and telling stories", units: Stage4.units)
    ]

    static let units: [Unit] = stages.flatMap(\.units)

    /// Every word once, in course order.
    static let words: [Word] = {
        var seen = Set<String>()
        return units.flatMap(\.words).filter { seen.insert($0.id).inserted }
    }()

    static let wordsByID = Dictionary(uniqueKeysWithValues: words.map { ($0.id, $0) })

    /// Exercises that can be revisited later, by ID.
    static let exercisesByID: [String: Exercise] = {
        let all = units.flatMap { $0.exercises + $0.reading.questions } + Stories.all.flatMap(\.reading.questions)
        return Dictionary(uniqueKeysWithValues: all.map { ($0.id, $0) })
    }()
}
