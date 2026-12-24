import Foundation

/// Writes whole numbers from 0 to 9999 in French, using traditional spelling.
enum FrenchNumber {
    private static let small = [
        "zéro", "un", "deux", "trois", "quatre", "cinq", "six", "sept", "huit", "neuf", "dix",
        "onze", "douze", "treize", "quatorze", "quinze", "seize", "dix-sept", "dix-huit", "dix-neuf"
    ]
    private static let tens = [2: "vingt", 3: "trente", 4: "quarante", 5: "cinquante", 6: "soixante"]

    static func words(_ n: Int) -> String {
        switch n {
        case ..<0: return "moins " + words(-n)
        case 0..<20: return small[n]
        case 20..<70:
            let ten = tens[n / 10] ?? "", unit = n % 10
            if unit == 0 { return ten }
            return unit == 1 ? "\(ten) et un" : "\(ten)-\(small[unit])"
        case 70..<80:
            return n == 71 ? "soixante et onze" : "soixante-" + small[n - 60]
        case 80: return "quatre-vingts"
        case 81..<100: return "quatre-vingt-" + small[n - 80]
        case 100..<1000:
            let hundreds = n / 100, rest = n % 100
            let head = hundreds == 1 ? "cent" : small[hundreds] + " cent"
            if rest == 0 { return hundreds == 1 ? head : head + "s" }
            return head + " " + words(rest)
        case 1000..<10_000:
            let thousands = n / 1000, rest = n % 1000
            let head = thousands == 1 ? "mille" : small[thousands] + " mille"
            return rest == 0 ? head : head + " " + words(rest)
        default: return String(n)
        }
    }

    /// Traditional spelling, plus the 1990 reform spelling with hyphens throughout.
    static func accepted(_ n: Int) -> [String] {
        let traditional = words(n)
        let reformed = traditional.replacingOccurrences(of: " ", with: "-")
        return traditional == reformed ? [traditional] : [traditional, reformed]
    }

    static func explanation(_ n: Int) -> String {
        switch n % 100 {
        case 71: return "71 is 60 + 11, joined with **et**."
        case 70...79: return "70 to 79 are built as 60 + 10, 60 + 11, 60 + 12…"
        case 80: return "80 is « four twenties ». **Vingts** takes an **-s** only when nothing follows."
        case 81...89: return "81 to 89 are 4 × 20 + a unit. No **-s** on **vingt**, and no **et**."
        case 90...99: return "90 to 99 are 4 × 20 + 10, 11, 12…"
        case 21, 31, 41, 51, 61: return "21, 31, 41, 51 and 61 use **et un**."
        default: return n >= 200 && n < 1000 && n % 100 == 0 ? "**Cents** takes an **-s** only when nothing follows." : ""
        }
    }
}
