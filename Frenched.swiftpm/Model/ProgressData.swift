import Foundation

/// Everything the app remembers about the learner. Plain data, saved on the device as JSON.
struct ProgressData: Codable, Equatable {
    struct Card: Codable, Equatable {
        /// 0 = new or forgotten, 5 = well known.
        var box: Int
        var due: Date
    }

    var xp = 0
    /// "u3.lesson" and so on; stories are "story.<id>".
    var done: Set<String> = []
    var best: [String: Double] = [:]
    var cards: [String: Card] = [:]
    var mistakes: [String] = []
    /// XP by day, keyed "2025-01-31".
    var days: [String: Int] = [:]
    var dailyGoal = 50

    static let intervals: [Int] = [0, 1, 3, 7, 16, 35]

    static func key(_ date: Date, _ calendar: Calendar = .current) -> String {
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", c.year ?? 0, c.month ?? 0, c.day ?? 0)
    }

    mutating func earn(_ points: Int, on date: Date = Date()) {
        xp += points
        days[Self.key(date), default: 0] += points
    }

    /// Days in a row with some practice. Today not being done yet does not break it.
    func streak(today: Date = Date(), calendar: Calendar = .current) -> Int {
        var day = today
        if days[Self.key(day, calendar)] == nil {
            day = calendar.date(byAdding: .day, value: -1, to: day) ?? day
        }
        var count = 0
        while days[Self.key(day, calendar)] != nil {
            count += 1
            guard let previous = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = previous
        }
        return count
    }

    /// Spaced repetition: a remembered word waits longer, a forgotten one starts again.
    mutating func review(_ wordID: String, remembered: Bool, on date: Date = Date(), calendar: Calendar = .current) {
        let old = cards[wordID]?.box ?? 0
        let box = remembered ? min(old + 1, 5) : 0
        let start = calendar.startOfDay(for: date)
        let due = calendar.date(byAdding: .day, value: Self.intervals[box], to: start) ?? date
        cards[wordID] = Card(box: box, due: due)
    }

    func isDue(_ wordID: String, on date: Date = Date()) -> Bool {
        guard let card = cards[wordID] else { return true }
        return card.due <= date
    }

    mutating func record(_ exerciseID: String, correct: Bool) {
        mistakes.removeAll { $0 == exerciseID }
        if !correct { mistakes.append(exerciseID) }
        if mistakes.count > 100 { mistakes.removeFirst(mistakes.count - 100) }
    }

    func isDone(_ unit: Unit, _ step: Step) -> Bool { done.contains("\(unit.id).\(step.rawValue)") }

    func fraction(_ unit: Unit) -> Double {
        Double(Step.allCases.filter { isDone(unit, $0) }.count) / Double(Step.allCases.count)
    }
}
