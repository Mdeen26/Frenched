import Foundation

enum Tense: String, CaseIterable, Identifiable {
    case present = "Présent"
    case perfect = "Passé composé"
    case near = "Futur proche"
    case imperfect = "Imparfait"
    case imperative = "Impératif"
    var id: String { rawValue }

    var use: String {
        switch self {
        case .present: return "What happens now or usually: *I speak, I am speaking*"
        case .perfect: return "A finished action in the past: *I spoke, I have spoken*"
        case .near: return "What is going to happen: *I am going to speak*"
        case .imperfect: return "How things were or used to be: *I was speaking, I used to speak*"
        case .imperative: return "Orders, advice and suggestions: *speak! let's speak!*"
        }
    }
}

/// A verb and the few facts needed to conjugate it in every tense the course teaches.
struct Verb: Identifiable, Hashable {
    let infinitive: String
    let en: String
    /// je, tu, il/elle/on, nous, vous, ils/elles, without pronouns.
    let present: [String]
    let participle: String
    let usesEtre: Bool
    let reflexive: Bool
    let group: String
    var id: String { infinitive }

    static let pronouns = ["je", "tu", "il", "nous", "vous", "ils"]
    static let labels = ["je", "tu", "il / elle / on", "nous", "vous", "ils / elles"]

    init(_ infinitive: String, _ en: String, _ present: String, pp: String, etre: Bool = false, group: String = "Irregular") {
        self.infinitive = infinitive
        self.en = en
        self.present = present.split(separator: " ").map(String.init)
        self.participle = pp
        self.reflexive = infinitive.hasPrefix("se ") || infinitive.hasPrefix("s'")
        self.usesEtre = etre || self.reflexive
        self.group = group
    }

    /// Regular -er verb. `strong` is the stem before a silent ending, for verbs such as acheter → achèt-.
    static func er(_ infinitive: String, _ en: String, strong: String? = nil, etre: Bool = false) -> Verb {
        let root = bareInfinitive(infinitive)
        let stem = String(root.dropLast(2))
        let quiet = strong ?? stem
        var nous = stem
        if stem.hasSuffix("g") { nous += "e" }
        if stem.hasSuffix("c") { nous = String(stem.dropLast()) + "ç" }
        let forms = [quiet + "e", quiet + "es", quiet + "e", nous + "ons", stem + "ez", quiet + "ent"]
        return Verb(infinitive, en, forms.joined(separator: " "), pp: stem + "é", etre: etre, group: "-er")
    }

    /// Regular -ir verb, like finir.
    static func ir(_ infinitive: String, _ en: String) -> Verb {
        let stem = String(infinitive.dropLast(2))
        let forms = ["is", "is", "it", "issons", "issez", "issent"].map { stem + $0 }
        return Verb(infinitive, en, forms.joined(separator: " "), pp: stem + "i", group: "-ir")
    }

    /// Regular -re verb, like vendre.
    static func re(_ infinitive: String, _ en: String, etre: Bool = false) -> Verb {
        let stem = String(infinitive.dropLast(2))
        let forms = ["s", "s", "", "ons", "ez", "ent"].map { stem + $0 }
        return Verb(infinitive, en, forms.joined(separator: " "), pp: stem + "u", etre: etre, group: "-re")
    }

    private static func bareInfinitive(_ s: String) -> String {
        if s.hasPrefix("se ") { return String(s.dropFirst(3)) }
        if s.hasPrefix("s'") { return String(s.dropFirst(2)) }
        return s
    }

    private func pronounObject(_ person: Int, before word: String) -> String {
        guard reflexive else { return "" }
        let full = ["me ", "te ", "se ", "nous ", "vous ", "se "][person]
        let elided = ["m'", "t'", "s'", "nous ", "vous ", "s'"][person]
        return word.startsWithVowelSound ? elided : full
    }

    private static let avoir = ["ai", "as", "a", "avons", "avez", "ont"]
    private static let etre = ["suis", "es", "est", "sommes", "êtes", "sont"]
    private static let aller = ["vais", "vas", "va", "allons", "allez", "vont"]

    /// The conjugated form without its subject, or nil when the form does not exist.
    func form(_ tense: Tense, _ person: Int) -> String? {
        switch tense {
        case .present:
            return pronounObject(person, before: present[person]) + present[person]
        case .perfect:
            let helper = (usesEtre ? Self.etre : Self.avoir)[person]
            return pronounObject(person, before: helper) + helper + " " + participle + agreement(person)
        case .near:
            let bare = Self.bareInfinitive(infinitive)
            return Self.aller[person] + " " + pronounObject(person, before: bare) + bare
        case .imperfect:
            let stem = infinitive == "être" ? "ét" : String(present[3].dropLast(3))
            var word = stem + ["ais", "ais", "ait", "ions", "iez", "aient"][person]
            if person == 3 || person == 4 {
                // The extra e and the cedilla are only needed before a.
                if stem.hasSuffix("ge") { word = String(stem.dropLast()) + ["", "", "", "ions", "iez"][person] }
                if stem.hasSuffix("ç") { word = String(stem.dropLast()) + "c" + ["", "", "", "ions", "iez"][person] }
            }
            return pronounObject(person, before: word) + word
        case .imperative:
            guard let index = [1: 0, 3: 1, 4: 2][person] else { return nil }
            if ["pouvoir", "devoir"].contains(infinitive) { return nil }
            let special = ["être": ["sois", "soyons", "soyez"], "avoir": ["aie", "ayons", "ayez"],
                           "savoir": ["sache", "sachons", "sachez"], "vouloir": ["veuille", "veuillons", "veuillez"]]
            if let forms = special[infinitive] { return forms[index] }
            var word = present[person]
            // -er verbs (and aller, ouvrir) lose the -s of tu.
            if person == 1, word.hasSuffix("es") || word == "vas" { word = String(word.dropLast()) }
            return reflexive ? word + ["-toi", "-nous", "-vous"][index] : word
        }
    }

    /// Optional endings with être, shown in brackets: allé(e)s.
    private func agreement(_ person: Int) -> String {
        guard usesEtre else { return "" }
        return ["(e)", "(e)", "", "(e)s", "(e)(s)", "s"][person]
    }

    /// Subject and verb together, with je → j' where needed.
    func full(_ tense: Tense, _ person: Int) -> String? {
        guard let form = form(tense, person) else { return nil }
        if tense == .imperative { return form }
        if person == 0 && form.startsWithVowelSound { return "j'" + form }
        return Self.pronouns[person] + " " + form
    }

    /// Text for the voice: no optional endings in brackets.
    func spoken(_ tense: Tense, _ person: Int) -> String? {
        full(tense, person)?
            .replacingOccurrences(of: "(e)", with: "")
            .replacingOccurrences(of: "(s)", with: "")
    }
}

enum Verbs {
    static let all: [Verb] = [
        Verb("être", "to be", "suis es est sommes êtes sont", pp: "été"),
        Verb("avoir", "to have", "ai as a avons avez ont", pp: "eu"),
        Verb("aller", "to go", "vais vas va allons allez vont", pp: "allé", etre: true),
        Verb("faire", "to do, to make", "fais fais fait faisons faites font", pp: "fait"),
        Verb("vouloir", "to want", "veux veux veut voulons voulez veulent", pp: "voulu"),
        Verb("pouvoir", "to be able to, can", "peux peux peut pouvons pouvez peuvent", pp: "pu"),
        Verb("devoir", "to have to, must", "dois dois doit devons devez doivent", pp: "dû"),
        Verb("savoir", "to know (a fact, how to)", "sais sais sait savons savez savent", pp: "su"),
        Verb("connaître", "to know (a person, a place)", "connais connais connaît connaissons connaissez connaissent", pp: "connu"),
        Verb("prendre", "to take", "prends prends prend prenons prenez prennent", pp: "pris"),
        Verb("apprendre", "to learn", "apprends apprends apprend apprenons apprenez apprennent", pp: "appris"),
        Verb("comprendre", "to understand", "comprends comprends comprend comprenons comprenez comprennent", pp: "compris"),
        Verb("mettre", "to put, to put on", "mets mets met mettons mettez mettent", pp: "mis"),
        Verb("boire", "to drink", "bois bois boit buvons buvez boivent", pp: "bu"),
        Verb("voir", "to see", "vois vois voit voyons voyez voient", pp: "vu"),
        Verb("lire", "to read", "lis lis lit lisons lisez lisent", pp: "lu"),
        Verb("écrire", "to write", "écris écris écrit écrivons écrivez écrivent", pp: "écrit"),
        Verb("dire", "to say", "dis dis dit disons dites disent", pp: "dit"),
        Verb("venir", "to come", "viens viens vient venons venez viennent", pp: "venu", etre: true),
        Verb("partir", "to leave", "pars pars part partons partez partent", pp: "parti", etre: true),
        Verb("sortir", "to go out", "sors sors sort sortons sortez sortent", pp: "sorti", etre: true),
        Verb("dormir", "to sleep", "dors dors dort dormons dormez dorment", pp: "dormi"),
        Verb("ouvrir", "to open", "ouvre ouvres ouvre ouvrons ouvrez ouvrent", pp: "ouvert"),
        .er("parler", "to speak"),
        .er("aimer", "to like, to love"),
        .er("habiter", "to live (somewhere)"),
        .er("travailler", "to work"),
        .er("regarder", "to watch, to look at"),
        .er("écouter", "to listen to"),
        .er("donner", "to give"),
        .er("chercher", "to look for"),
        .er("étudier", "to study"),
        .er("manger", "to eat"),
        .er("commencer", "to begin"),
        .er("acheter", "to buy", strong: "achèt"),
        .er("préférer", "to prefer", strong: "préfèr"),
        .er("payer", "to pay", strong: "pai"),
        .er("arriver", "to arrive", etre: true),
        .er("rester", "to stay", etre: true),
        .er("se lever", "to get up", strong: "lèv"),
        .er("se laver", "to wash (oneself)"),
        .er("s'habiller", "to get dressed"),
        .er("se coucher", "to go to bed"),
        .er("s'appeler", "to be called", strong: "appell"),
        .ir("finir", "to finish"),
        .ir("choisir", "to choose"),
        .ir("réussir", "to succeed"),
        .re("vendre", "to sell"),
        .re("attendre", "to wait for"),
        .re("répondre", "to answer"),
        .re("descendre", "to go down", etre: true)
    ]
}
