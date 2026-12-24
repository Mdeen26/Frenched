// Checks the course content and the logic behind the exercises.
// Run with Tests/run.sh. Needs a Swift compiler, but not Apple's SDKs.
import Foundation

var failures = 0
func expect(_ ok: Bool, _ message: @autoclosure () -> String) {
    if !ok { failures += 1; print("FAIL: \(message())") }
}
func equal<T: Equatable>(_ a: T, _ b: T, _ label: String = "") { expect(a == b, "\(label) got \(a), wanted \(b)") }

// MARK: Content

func tokens(_ s: String) -> [String] { s.typeset.split(separator: " ").map { AnswerChecker.normalise(String($0)) }.sorted() }

func check(_ e: Exercise, _ place: String) {
    switch e.kind {
    case .choice(let prompt, let options, _):
        expect(options.count >= 2, "\(place): too few options in \(prompt)")
        expect(Set(options).count == options.count, "\(place): repeated option in \(prompt)")
        expect(prompt.components(separatedBy: "___").count <= 2, "\(place): two gaps in \(prompt)")
    case .typed(_, let sentence, let accepted, _, _):
        if let sentence { expect(sentence.components(separatedBy: "___").count == 2, "\(place): needs one gap: \(sentence)") }
        expect(!accepted.contains(""), "\(place): empty answer")
        for a in accepted { equal(AnswerChecker.check(a, against: accepted), .correct, place) }
    case .dictation(let fr, let en):
        expect(!fr.isEmpty && !en.isEmpty, "\(place): empty dictation")
    case .order(_, let accepted, let extra):
        for a in accepted.dropFirst() { equal(tokens(a), tokens(accepted[0]), "\(place) alternative order") }
        for x in extra {
            expect(!accepted[0].split(separator: " ").map(String.init).contains(x), "\(place): distractor \(x) is also in the answer")
        }
    case .match(let pairs):
        equal(Set(pairs.map(\.en)).count, pairs.count, "\(place) match")
    }
}

equal(Course.units.map(\.number), Array(1...24), "unit numbers")
for unit in Course.units {
    let u = "Unit \(unit.number)"
    expect(unit.pages.count >= 3, "\(u): lesson pages")
    expect(unit.words.count >= 16, "\(u): only \(unit.words.count) words")
    expect(unit.reading.questions.count >= 3, "\(u): reading questions")
    expect(unit.exercises.count >= 8, "\(u): exercises")
    equal(Set(unit.words.map(\.id)).count, unit.words.count, "\(u) duplicate words")
    for page in unit.pages {
        expect(page.check != nil, "\(u): no check on \(page.title)")
        if let c = page.check { check(c, "\(u) \(page.title)") }
        for case .table(let t) in page.blocks {
            for row in t.rows { equal(row.count, t.headers.count, "\(u) table \(t.headers) \(row)") }
            expect(t.spoken.allSatisfy { $0 < t.headers.count }, "\(u) spoken columns \(t.headers)")
        }
        for case .examples(let list) in page.blocks {
            for x in list { expect(!x.en.isEmpty, "\(u): no English for \(x.fr)") }
        }
    }
    for e in unit.exercises + unit.reading.questions { check(e, "\(u) \(e.id)") }
    for word in unit.words {
        expect(!word.fr.contains("/") && !word.fr.contains("("), "\(u): \(word.fr) must be plain, it is used for spelling")
        let isNoun = ["le ", "la ", "les ", "l'", "un ", "une "].contains { word.fr.hasPrefix($0) }
        expect(!isNoun || word.gender != nil, "\(u): \(word.fr) needs a gender")
    }
}
for s in Stories.all { for q in s.reading.questions { check(q, "Story \(s.id)") } }
equal(Course.exercisesByID.count, Course.units.reduce(0) { $0 + $1.exercises.count + $1.reading.questions.count } + Stories.all.reduce(0) { $0 + $1.reading.questions.count }, "exercise IDs")
for (unit, limit) in [(0, 6), (5, 6)] { expect(Generators.dictation([Course.units[unit]]).count >= limit, "dictation pool for unit \(unit + 1)") }

// MARK: Verbs

func table(_ infinitive: String, _ tense: Tense) -> [String] {
    let verb = Verbs.all.first { $0.infinitive == infinitive }!
    return (0..<6).compactMap { verb.full(tense, $0) }
}
equal(Set(Verbs.all.map(\.id)).count, Verbs.all.count, "verb IDs")
for v in Verbs.all { equal(v.present.count, 6, v.infinitive) }
equal(table("manger", .present), ["je mange", "tu manges", "il mange", "nous mangeons", "vous mangez", "ils mangent"])
equal(table("manger", .imperfect), ["je mangeais", "tu mangeais", "il mangeait", "nous mangions", "vous mangiez", "ils mangeaient"])
equal(table("commencer", .present)[3], "nous commençons")
equal(table("commencer", .imperfect), ["je commençais", "tu commençais", "il commençait", "nous commencions", "vous commenciez", "ils commençaient"])
equal(table("acheter", .present), ["j'achète", "tu achètes", "il achète", "nous achetons", "vous achetez", "ils achètent"])
equal(table("préférer", .present), ["je préfère", "tu préfères", "il préfère", "nous préférons", "vous préférez", "ils préfèrent"])
equal(table("étudier", .imperfect)[3], "nous étudiions")
equal(table("être", .imperfect), ["j'étais", "tu étais", "il était", "nous étions", "vous étiez", "ils étaient"])
equal(table("faire", .imperfect)[0], "je faisais")
equal(table("s'appeler", .present), ["je m'appelle", "tu t'appelles", "il s'appelle", "nous nous appelons", "vous vous appelez", "ils s'appellent"])
equal(table("se lever", .perfect), ["je me suis levé(e)", "tu t'es levé(e)", "il s'est levé", "nous nous sommes levé(e)s", "vous vous êtes levé(e)(s)", "ils se sont levés"])
equal(table("s'habiller", .near)[0], "je vais m'habiller")
equal(table("s'habiller", .imperfect)[0], "je m'habillais")
equal(table("se lever", .imperative), ["lève-toi", "levons-nous", "levez-vous"])
equal(table("aller", .imperative), ["va", "allons", "allez"])
equal(table("finir", .imperative), ["finis", "finissons", "finissez"])
equal(table("ouvrir", .imperative)[0], "ouvre")
equal(table("être", .imperative), ["sois", "soyons", "soyez"])
equal(table("finir", .present), ["je finis", "tu finis", "il finit", "nous finissons", "vous finissez", "ils finissent"])
equal(table("vendre", .present), ["je vends", "tu vends", "il vend", "nous vendons", "vous vendez", "ils vendent"])
equal(table("avoir", .perfect)[0], "j'ai eu")
equal(Generators.agreementVariants("vous êtes allé(e)(s)"), ["vous êtes allé", "vous êtes allés", "vous êtes allée", "vous êtes allées"])
for e in Generators.conjugation(Verbs.all, tenses: Tense.allCases, count: 60) { check(e, e.id) }

// MARK: Numbers

for (n, text) in [(0, "zéro"), (17, "dix-sept"), (21, "vingt et un"), (69, "soixante-neuf"), (70, "soixante-dix"), (71, "soixante et onze"),
                  (77, "soixante-dix-sept"), (80, "quatre-vingts"), (81, "quatre-vingt-un"), (91, "quatre-vingt-onze"), (99, "quatre-vingt-dix-neuf"),
                  (100, "cent"), (180, "cent quatre-vingts"), (200, "deux cents"), (201, "deux cent un"), (1000, "mille"),
                  (1789, "mille sept cent quatre-vingt-neuf"), (2000, "deux mille"), (9999, "neuf mille neuf cent quatre-vingt-dix-neuf")] {
    equal(FrenchNumber.words(n), text, "\(n)")
}
equal(Set((0...9999).map(FrenchNumber.words)).count, 10_000, "numbers are distinct")

// MARK: Marking answers

typealias V = AnswerChecker.Verdict
for (typed, answer, verdict) in [
    ("je m\u{2019}appelle paul", "Je m'appelle Paul.", V.correct), ("  Bonsoir,  monsieur ", "Bonsoir, monsieur.", .correct),
    ("Quelle heure est-il?", "Quelle heure est-il ?", .correct), ("quelle heure est il", "Quelle heure est-il ?", .accentSlip),
    ("francais", "français", .accentSlip), ("ma soeur", "ma sœur", .accentSlip), ("ou", "où", .accentSlip),
    ("e\u{301}cole", "école", .correct), ("il son", "ils sont", .wrong), ("", "oui", .wrong), ("...", "oui", .wrong),
    ("qu' est-ce que c' est", "Qu'est-ce que c'est ?", .correct)
] { equal(AnswerChecker.check(typed, against: [answer]), verdict, "\(typed) / \(answer)") }
equal(SpellingDiff.marks(typed: "francais", answer: "français").filter { !$0.ok }.map(\.letter), ["ç"], "diff")
equal(SpellingDiff.marks(typed: "apelle", answer: "appelle").filter { !$0.ok }.count, 1, "diff")
equal(SpellingDiff.marks(typed: "", answer: "oui").filter { !$0.ok }.count, 3, "diff")
equal("Il n'a pas ___ argent. (de)".fillingGap(with: "d'"), "Il n'a pas d'argent.", "gap")
equal("Ça va ?".typeset, "Ça va\u{202F}?", "typeset")

// MARK: Progress

var cal = Calendar(identifier: .gregorian); cal.timeZone = TimeZone(identifier: "Europe/Paris")!
var p = ProgressData()
let day0 = cal.date(from: DateComponents(year: 2025, month: 3, day: 31, hour: 22))!
func day(_ n: Int) -> Date { cal.date(byAdding: .day, value: n, to: day0)! }
for n in 0..<3 { p.days[ProgressData.key(day(n), cal)] = 10 }
equal(p.streak(today: day(2), calendar: cal), 3, "streak")
equal(p.streak(today: day(3), calendar: cal), 3, "streak before today's practice")
equal(p.streak(today: day(4), calendar: cal), 0, "broken streak")
p.review("le pain", remembered: true, on: day0, calendar: cal)
expect(!p.isDue("le pain", on: day0) && p.isDue("le pain", on: day(1)), "due next day")
p.review("le pain", remembered: false, on: day(1), calendar: cal)
equal(p.cards["le pain"]!.box, 0, "forgotten word starts again")
p.record("u1.e1", correct: false); p.record("u1.e1", correct: false); equal(p.mistakes, ["u1.e1"], "mistakes")
p.record("u1.e1", correct: true); equal(p.mistakes, [], "mistake cleared")
let copy = try JSONDecoder().decode(ProgressData.self, from: JSONEncoder().encode(p))
equal(copy, p, "save and load")

print("\(Course.units.count) units, \(Course.words.count) words, \(Course.exercisesByID.count) exercises, \(Verbs.all.count) verbs, \(Stories.all.count) stories")
print(failures == 0 ? "All checks passed" : "\(failures) failed")
exit(failures == 0 ? 0 : 1)
