import Foundation

enum Stage2 {
    static let units: [Unit] = [questions, adjectives, family, town, food, shopping]

    static let questions = Unit(
        7, "Oui ou non ?", "Negatives and questions", icon: "questionmark.bubble.fill",
        goals: ["Say what is not true", "Ask questions in three ways", "Use the question words"],
        pages: [
            Page("Ne … pas", [
                .text("Wrap the verb in two words: **ne** before, **pas** after. Before a vowel or silent **h**, **ne** becomes **n'**."),
                .ex(["Je ne parle pas italien.|I don't speak Italian.", "Elle n'est pas fatiguée.|She is not tired.", "Nous n'aimons pas le café.|We don't like coffee."]),
                .text("Other negatives follow the same frame."),
                .grid("Negative|Example|Meaning", ["ne … jamais|Je ne travaille jamais.|I never work.", "ne … plus|Il n'habite plus ici.|He no longer lives here.", "ne … rien|Tu ne manges rien.|You eat nothing.", "ne … personne|Je ne connais personne.|I don't know anybody."], say: [1]),
                .tip("In relaxed speech people drop **ne**: *je sais pas*. Keep it in writing.")
            ], check: build("I don't like sport.", "Je n'aime pas le sport.", extra: ["ne"])),
            Page("Not any: pas de", [
                .text("After a negative, **un, une, des** become **de** (or **d'**)."),
                .ex(["J'ai un chat. Je n'ai pas de chat.|I have a cat. I don't have a cat.", "Il a des amis. Il n'a pas d'amis.|He has friends. He has no friends."]),
                .warning("Two exceptions. **Être** keeps the article: **Ce n'est pas un chat**. And **le, la, les** never change: **Je n'aime pas le thé**.")
            ], check: choose("Je n'ai pas ___ voiture.", ["de", "une", "la"], "**Une** becomes **de** after **pas**.")),
            Page("Three ways to ask", [
                .grid("Style|Question", ["relaxed: raise your voice|Tu aimes le thé ?", "neutral: add est-ce que|Est-ce que tu aimes le thé ?", "formal: swap verb and subject|Aimez-vous le thé ?"], say: [1]),
                .text("**Est-ce que** (say *ess-kuh*) turns any sentence into a question without changing the word order. Before a vowel it becomes **est-ce qu'**."),
                .warning("With swapped **il / elle / on** after a vowel, add **-t-** to make it easier to say: **Parle-t-il français ?** **A-t-elle un chien ?**"),
                .tip("To say yes to a *negative* question, use **si**: *Tu n'aimes pas le chocolat ? **Si !***")
            ], check: choose("« Tu n'es pas français ? » You are! You say:", ["Si !", "Oui !", "Non !"], "**Si** contradicts a negative question.")),
            Page("Question words", [
                .grid("French|English|Example", ["qui|who|Qui est-ce ?", "que, qu'|what|Qu'est-ce que tu manges ?", "où|where|Où est la gare ?", "quand|when|Quand est-ce que tu arrives ?", "comment|how|Comment ça va ?", "pourquoi|why|Pourquoi est-ce qu'il travaille ?", "combien de|how many|Combien d'enfants avez-vous ?", "quel, quelle|which, what|Quel âge as-tu ?"], say: [2]),
                .text("Answer **pourquoi** with **parce que** (*because*). **Quel** agrees with its noun: **quel livre**, **quelle table**, **quels livres**, **quelles tables**.")
            ], check: choose("___ est la gare ? Là, à gauche.", ["Où", "Qui", "Quand"], "The answer is a place."))
        ],
        words: [w("qui", "who"), w("quand", "when"), w("comment", "how"), w("pourquoi", "why"), w("parce que", "because"), w("jamais", "never"), w("rien", "nothing"), w("personne", "nobody"), w("une question", "a question"), w("une réponse", "an answer"), w("fatigué", "tired"), w("la gare", "railway station"), w("mais", "but"), w("maintenant", "now"), w("ici", "here"), w("peut-être", "maybe")],
        reading: Reading("Un nouveau voisin", intro: "Madame Petit asks her new neighbour a lot of questions.", [
            "Mme Petit|Bonjour ! Vous êtes le nouveau voisin ?|Hello! Are you the new neighbour?",
            "Alex|Oui, bonjour. Je m'appelle Alex.|Yes, hello. My name is Alex.",
            "Mme Petit|Est-ce que vous êtes français ?|Are you French?",
            "Alex|Non, je ne suis pas français. Je suis belge.|No, I'm not French. I'm Belgian.",
            "Mme Petit|Avez-vous des enfants ?|Do you have any children?",
            "Alex|Non, je n'ai pas d'enfants. Mais j'ai un chien.|No, I don't have any children. But I have a dog.",
            "Mme Petit|Pourquoi est-ce que vous êtes à Nantes ?|Why are you in Nantes?",
            "Alex|Parce que je travaille ici. Et parce que j'aime la mer !|Because I work here. And because I love the sea!"
        ], questions: [
            choose("Alex est…", ["belge", "français", "canadien"]),
            choose("What does Alex have?", ["a dog but no children", "children but no dog", "a dog and children"]),
            choose("Pourquoi est-ce qu'Alex est à Nantes ?", ["parce qu'il travaille à Nantes", "parce que sa famille est à Nantes", "parce qu'il est en vacances"])
        ]),
        exercises: [
            build("She doesn't work.", "Elle ne travaille pas.", extra: ["n'est"]),
            fill("Je ___ pas français.", "ne suis", "**Ne** before the verb, **pas** after it.", en: "I am not French."),
            fill("Il n'a pas ___ argent.", "d'|d", "**De** becomes **d'** before a vowel.", en: "He has no money."),
            choose("___ est-ce que tu arrives ? Demain.", ["Quand", "Où", "Pourquoi"]),
            choose("___ est ton adresse ?", ["Quelle", "Quel", "Qu'"], "**Adresse** is feminine."),
            say("Do you speak English? (formal, with est-ce que)", "Est-ce que vous parlez anglais ?"),
            say("I never eat chocolate.", "Je ne mange jamais de chocolat.", "**Du** becomes **de** after a negative."),
            hear("Pourquoi est-ce que tu travailles ?", "Why are you working?")
        ])

    static let adjectives = Unit(
        8, "Grand et petit", "Adjectives, colours and descriptions", icon: "paintpalette.fill",
        goals: ["Make adjectives agree", "Put adjectives in the right place", "Describe people and things"],
        pages: [
            Page("Agreement", [
                .text("An adjective matches its noun. Add **-e** for feminine, **-s** for plural, **-es** for both."),
                .grid("|Singular|Plural", ["masculine|un sac noir|des sacs noirs", "feminine|une table noire|des tables noires"], say: [1, 2]),
                .text("If the adjective already ends in **-e**, the feminine looks the same: **rouge**, **jeune**, **facile**."),
                .grid("Ending|Masculine|Feminine", ["-eux to -euse|heureux|heureuse", "-if to -ive|sportif|sportive", "-er to -ère|cher|chère", "double the consonant|gentil|gentille", "double the consonant|bon|bonne", "irregular|blanc|blanche", "irregular|long|longue"], say: [1, 2])
            ], check: fill("Marie est ___. (heureux)", "heureuse", "**-eux** becomes **-euse**.", en: "Marie is happy.")),
            Page("Before or after the noun?", [
                .text("Most adjectives come **after** the noun, including all colours and nationalities."),
                .ex(["une voiture rouge|a red car", "un film français|a French film"]),
                .text("A short list comes **before**. Remember **BAGS**: Beauty (*beau, joli*), Age (*jeune, vieux, nouveau*), Goodness (*bon, mauvais*), Size (*petit, grand, gros*)."),
                .ex(["une petite maison|a small house", "un bon restaurant|a good restaurant", "un jeune homme|a young man"]),
                .tip("**Très** means *very* and never changes: **Elle est très grande**.")
            ], check: build("a small white car", "une petite voiture blanche", extra: ["blanc", "un"])),
            Page("Beau, nouveau, vieux", [
                .text("These three common adjectives have an extra form for a masculine noun that starts with a vowel or silent **h**."),
                .grid("Masculine|Before a vowel|Feminine|Meaning", ["beau|bel|belle|beautiful, handsome", "nouveau|nouvel|nouvelle|new", "vieux|vieil|vieille|old"], say: [0, 1, 2]),
                .ex(["un bel appartement|a beautiful flat", "un vieil ami|an old friend", "une nouvelle école|a new school", "de beaux yeux|beautiful eyes"])
            ], check: choose("un ___ homme", ["vieil", "vieux", "vieille"], "**Homme** has a silent **h**, so use **vieil**.")),
            Page("Colours and people", [
                .grid("Masculine|Feminine|Meaning", ["bleu|bleue|blue", "vert|verte|green", "noir|noire|black", "blanc|blanche|white", "gris|grise|grey", "rouge|rouge|red", "jaune|jaune|yellow", "marron|marron|brown (never changes)"], say: [0, 1]),
                .ex(["Il est grand et brun.|He is tall and dark-haired.", "Elle a les yeux bleus.|She has blue eyes.", "Il a les cheveux courts.|He has short hair."]),
                .warning("Hair is plural in French: **les cheveux**. **Le cheveu** is one single hair.")
            ], check: choose("Elle a les yeux ___.", ["verts", "vert", "vertes"], "**Les yeux** is masculine plural."))
        ],
        words: [w("grand", "tall, big"), w("petit", "small, short"), w("beau", "beautiful, handsome", note: "Feminine: belle"), w("jeune", "young"), w("vieux", "old", note: "Feminine: vieille"), w("nouveau", "new", note: "Feminine: nouvelle"), w("bon", "good", note: "Feminine: bonne"), w("mauvais", "bad"), w("heureux", "happy", note: "Feminine: heureuse"), w("gentil", "kind", note: "Feminine: gentille"), w("rouge", "red"), w("bleu", "blue"), w("vert", "green"), w("blanc", "white", note: "Feminine: blanche"), w("noir", "black"), w("les cheveux", "hair", .m), w("les yeux", "eyes", .m)],
        reading: Reading("Qui est-ce ?", intro: "Read the description of two flatmates.", [
            "|J'ai deux colocataires : Inès et Théo.|I have two flatmates: Inès and Théo.",
            "|Inès est grande et brune. Elle a les cheveux longs et les yeux verts.|Inès is tall and dark-haired. She has long hair and green eyes.",
            "|Elle est très gentille et un peu timide.|She is very kind and a little shy.",
            "|Théo est petit et blond. Il est drôle et sportif.|Théo is short and blond. He is funny and sporty.",
            "|Nous avons un vieil appartement, mais il est beau.|We have an old flat, but it is beautiful.",
            "|Dans le salon, il y a une petite table blanche et des chaises rouges.|In the living room, there is a small white table and some red chairs.",
            "|C'est un bon endroit pour habiter.|It's a good place to live."
        ], questions: [
            choose("Qui a les yeux verts ?", ["Inès", "Théo", "les deux"]),
            choose("Comment est Théo ?", ["petit, blond et sportif", "grand, brun et timide", "petit, brun et triste"]),
            choose("Why « vieil » and not « vieux »?", ["Appartement starts with a vowel", "Appartement is feminine", "It is plural"])
        ]),
        exercises: [
            fill("Les fleurs sont ___. (blanc)", "blanches", "**Fleur** is feminine: **blanche** + **-s**.", en: "The flowers are white."),
            fill("Ma sœur est ___. (sportif)", "sportive", en: "My sister is sporty."),
            choose("Which is correct?", ["une grande maison bleue", "une maison grande bleue", "une bleue grande maison"], "Size goes before, colour after."),
            choose("C'est un ___ hôtel.", ["bel", "beau", "belle"], "Use **bel** before a silent **h**."),
            build("I have a new black bag.", "J'ai un nouveau sac noir.", extra: ["nouvelle", "noire"]),
            say("She has blue eyes.", "Elle a les yeux bleus."),
            say("They (men) are happy.", "Ils sont heureux.|Ils sont contents.", "A word ending in **-x** does not change in the masculine plural."),
            hear("une bonne question", "a good question")
        ])

    static let family = Unit(
        9, "Ma famille", "Family and possessives", icon: "figure.2.and.child.holdinghands",
        goals: ["Name family members", "Say my, your, his, her, our, their", "Describe a family"],
        pages: [
            Page("My, your, his, her", [
                .text("The possessive agrees with **the thing owned**, not with the owner."),
                .grid("|Masculine|Feminine|Plural", ["my|mon père|ma mère|mes parents", "your (tu)|ton père|ta mère|tes parents", "his / her|son père|sa mère|ses parents", "our|notre père|notre mère|nos parents", "your (vous)|votre père|votre mère|vos parents", "their|leur père|leur mère|leurs parents"], say: [1, 2, 3]),
                .warning("**Son père** can mean *his father* or *her father*. The word **père** is masculine, and that is all that counts.")
            ], check: choose("Paul adore ___ mère.", ["sa", "son", "ses"], "**Mère** is feminine, so **sa**, even though Paul is a man.")),
            Page("Mon amie", [
                .text("Before a feminine word that starts with a vowel or silent **h**, use **mon, ton, son**. It avoids two vowels in a row."),
                .ex(["mon amie Léa|my friend Léa", "ton école|your school", "son histoire|his / her story"]),
                .text("If another word comes in between, go back to the normal rule: **ma meilleure amie** (*my best friend*).")
            ], check: choose("C'est ___ idée. (my)", ["mon", "ma", "mes"], "**Idée** is feminine but starts with a vowel.")),
            Page("Talking about the family", [
                .ex(["Tu as des frères et sœurs ?|Do you have any brothers and sisters?", "J'ai un frère et deux sœurs.|I have one brother and two sisters.", "Je suis fils unique. / Je suis fille unique.|I'm an only child. (boy / girl)", "Mes parents sont divorcés.|My parents are divorced.", "Ma tante est mariée.|My aunt is married.", "Voici mes grands-parents.|These are my grandparents."]),
                .tip("**La femme** means both *woman* and *wife*. **La fille** means both *girl* and *daughter*. Context tells you which.")
            ], check: choose("La mère de mon père est ma…", ["grand-mère", "tante", "cousine"], "Your father's mother is your grandmother."))
        ],
        words: [w("la mère", "mother"), w("les parents", "parents", .m), w("le frère", "brother"), w("le fils", "son", note: "Pronounced feess: the l is silent, the s is not."), w("la fille", "daughter, girl"), w("le mari", "husband"), w("la grand-mère", "grandmother"), w("le grand-père", "grandfather"), w("l'oncle", "uncle", .m), w("la tante", "aunt"), w("le cousin", "cousin (male)"), w("la cousine", "cousin (female)"), w("le bébé", "baby"), w("marié", "married"), w("célibataire", "single"), w("ensemble", "together")],
        reading: Reading("La photo de famille", intro: "Chloé shows a photo to Marc.", [
            "Marc|C'est ta famille ?|Is this your family?",
            "Chloé|Oui. Voici ma mère, Sophie, et mon père, Denis.|Yes. This is my mother, Sophie, and my father, Denis.",
            "Marc|Et la jeune femme avec le bébé ?|And the young woman with the baby?",
            "Chloé|C'est ma sœur Julie, avec son fils Léo.|It's my sister Julie, with her son Léo.",
            "Marc|Il est mignon ! Et l'homme à gauche ?|He's cute! And the man on the left?",
            "Chloé|C'est mon oncle Pierre. Sa femme n'est pas sur la photo.|It's my uncle Pierre. His wife isn't in the photo.",
            "Marc|Et vos grands-parents, où habitent-ils ?|And where do your grandparents live?",
            "Chloé|Nos grands-parents habitent à Lille avec leurs deux chiens.|Our grandparents live in Lille with their two dogs."
        ], questions: [
            choose("Léo est le fils de…", ["Julie", "Chloé", "Sophie"]),
            choose("Qui n'est pas sur la photo ?", ["la femme de Pierre", "l'oncle Pierre", "le bébé"]),
            choose("Whose dogs are they?", ["the grandparents'", "Chloé's", "Marc's"], "**Leurs** means *their*.")
        ]),
        exercises: [
            fill("Où est ___ voiture ? (your, formal)", "votre", en: "Where is your car?"),
            fill("Ils adorent ___ enfants. (their)", "leurs", "Plural noun, so **leurs** with **-s**.", en: "They adore their children."),
            choose("C'est l'école de Julie. C'est ___ école.", ["son", "sa", "ses"], "**École** starts with a vowel, so **son**."),
            choose("Le frère de ma mère est mon…", ["oncle", "cousin", "grand-père"]),
            build("My brother doesn't have any children.", "Mon frère n'a pas d'enfants.", extra: ["ma", "des"]),
            say("Her father is tall.", "Son père est grand."),
            say("Our parents are in Paris.", "Nos parents sont à Paris."),
            hear("Ma sœur est mariée.", "My sister is married.")
        ])

    static let town = Unit(
        10, "En ville", "Going places: aller, à and de", icon: "building.2.fill",
        goals: ["Conjugate aller", "Contract à and de with the article", "Say where things are"],
        pages: [
            Page("Aller: to go", [
                .text("**Aller** ends in **-er** but is completely irregular."),
                .grid("|aller|Meaning", ["je|vais|I go, I am going", "tu|vas|you go", "il / elle / on|va|he / she goes, we go", "nous|allons|we go", "vous|allez|you go", "ils / elles|vont|they go"], say: [0, 1]),
                .ex(["Je vais à la plage.|I'm going to the beach.", "On va au cinéma ?|Shall we go to the cinema?", "On y va !|Let's go!"])
            ], check: fill("Ils ___ à Marseille. (aller)", "vont", en: "They are going to Marseille.")),
            Page("À + le = au, de + le = du", [
                .text("**À** means *to, at, in*. **De** means *from, of*. Both merge with **le** and **les**, never with **la** or **l'**."),
                .grid("|le|la|l'|les", ["à|au parc|à la gare|à l'école|aux toilettes", "de|du parc|de la gare|de l'école|des toilettes"], say: [1, 2, 3, 4]),
                .ex(["Je vais au marché.|I'm going to the market.", "Elle arrive du bureau.|She is coming from the office.", "la porte de l'école|the school door"]),
                .warning("~~à le~~ and ~~de le~~ do not exist in front of a noun. Your ear will soon object to them.")
            ], check: choose("Je vais ___ musée.", ["au", "à le", "à la"], "**Le musée**: à + le = **au**.")),
            Page("Where is it?", [
                .grid("French|English", ["dans|in, inside", "sur|on", "sous|under", "devant|in front of", "derrière|behind", "entre|between", "à côté de|next to", "en face de|opposite", "près de|near", "loin de|far from"]),
                .ex(["Le café est en face de la gare.|The café is opposite the station.", "La banque est à côté du musée.|The bank is next to the museum.", "C'est loin ?|Is it far?"]),
                .tip("Phrases ending in **de** contract as usual: **à côté du parc**, **près des magasins**.")
            ], check: choose("La poste est à côté ___ cinéma.", ["du", "de la", "de"], "**Le cinéma**: de + le = **du**.")),
            Page("Asking for directions", [
                .ex(["Excusez-moi, où est la gare, s'il vous plaît ?|Excuse me, where is the station, please?", "Allez tout droit.|Go straight on.", "Tournez à gauche.|Turn left.", "Prenez la deuxième rue à droite.|Take the second street on the right.", "C'est à cinq minutes à pied.|It's five minutes on foot."]),
                .warning("**Tout droit** is *straight on*, **à droite** is *to the right*. You hear the final **t** only in **droite**.")
            ], check: choose("« Allez tout droit » means:", ["Go straight on", "Turn right", "Turn left"], "Listen for the final *t*: **droit** is straight, **droite** is right.", audio: "Allez tout droit."))
        ],
        words: [w("la ville", "town, city"), w("la rue", "street"), w("le marché", "market"), w("la boulangerie", "bakery"), w("la banque", "bank"), w("le musée", "museum"), w("l'église", "church", .f), w("la plage", "beach"), w("le parc", "park"), w("le magasin", "shop"), w("la bibliothèque", "library", note: "A bookshop is une librairie."), w("l'hôpital", "hospital", .m), w("à gauche", "on the left"), w("à droite", "on the right"), w("tout droit", "straight on"), w("à pied", "on foot")],
        reading: Reading("Où est la gare ?", intro: "A tourist asks the way.", [
            "Touriste|Excusez-moi, madame, où est la gare, s'il vous plaît ?|Excuse me, madam, where is the station, please?",
            "Passante|La gare ? Allez tout droit, puis tournez à gauche après l'église.|The station? Go straight on, then turn left after the church.",
            "Touriste|À gauche après l'église. C'est loin ?|Left after the church. Is it far?",
            "Passante|Non, c'est à dix minutes à pied. La gare est en face du parc.|No, it's ten minutes on foot. The station is opposite the park.",
            "Touriste|Et est-ce qu'il y a une boulangerie près de la gare ?|And is there a bakery near the station?",
            "Passante|Oui, à côté de la banque. Vous allez à Paris ?|Yes, next to the bank. Are you going to Paris?",
            "Touriste|Oui, nous allons au musée du Louvre !|Yes, we're going to the Louvre museum!"
        ], questions: [
            choose("Where should the tourist turn left?", ["after the church", "after the park", "at the bank"]),
            choose("La gare est en face…", ["du parc", "de la banque", "de l'église"]),
            choose("Où est la boulangerie ?", ["à côté de la banque", "dans la gare", "derrière le musée"])
        ]),
        exercises: [
            fill("Nous ___ à la plage. (aller)", "allons", en: "We are going to the beach."),
            fill("Elle va ___ toilettes.", "aux", "à + les = **aux**.", en: "She is going to the toilet."),
            fill("C'est la voiture ___ professeur.", "du", "de + le = **du**.", en: "It's the teacher's car."),
            choose("Le chat est ___ la table. (under)", ["sous", "sur", "devant"]),
            build("The bank is opposite the station.", "La banque est en face de la gare.", extra: ["du", "sur"]),
            say("I am going to the market.", "Je vais au marché."),
            say("Turn right. (vous)", "Tournez à droite."),
            hear("La gare est loin du musée.", "The station is far from the museum.")
        ])

    static let food = Unit(
        11, "À table !", "Food, drink and the partitive", icon: "fork.knife",
        goals: ["Say some with du, de la, de l'", "Give quantities", "Use prendre, boire and mettre"],
        pages: [
            Page("Some: du, de la, de l'", [
                .text("When you mean an unspecified amount of something you cannot count, use the **partitive** article."),
                .grid("With|Partitive|Example", ["masculine|du|du pain", "feminine|de la|de la viande", "vowel or silent h|de l'|de l'eau", "plural|des|des fruits"], say: [2]),
                .ex(["Je mange du fromage.|I'm eating (some) cheese.", "Tu veux de la soupe ?|Do you want some soup?"]),
                .text("Compare the whole category with a portion: **J'aime le fromage** (*I like cheese*), but **je mange du fromage** (*I'm eating some cheese*).")
            ], check: choose("Au petit déjeuner, je mange ___ confiture.", ["de la", "du", "la"], "**Confiture** is feminine and you eat some of it.")),
            Page("Quantities and negatives use de", [
                .text("After a quantity or a negative, the article shrinks to **de** (or **d'**)."),
                .ex(["un kilo de tomates|a kilo of tomatoes", "une bouteille d'eau|a bottle of water", "un peu de lait|a little milk", "beaucoup de sucre|a lot of sugar", "trop de sel|too much salt", "assez de pain|enough bread", "Je ne mange pas de viande.|I don't eat meat."])
            ], check: fill("beaucoup ___ fruits", "de", "Not **des**: a quantity word takes **de**.", en: "a lot of fruit")),
            Page("Prendre, boire, mettre", [
                .text("**Prendre** means *to take*, and also *to have* food or drink."),
                .grid("|prendre|boire|mettre", ["je|prends|bois|mets", "tu|prends|bois|mets", "il / elle / on|prend|boit|met", "nous|prenons|buvons|mettons", "vous|prenez|buvez|mettez", "ils / elles|prennent|boivent|mettent"], say: [0, 1]),
                .ex(["Je prends un café.|I'll have a coffee.", "Nous buvons du thé.|We drink tea.", "Il met du beurre sur son pain.|He puts butter on his bread."]),
                .tip("**Apprendre** (*to learn*) and **comprendre** (*to understand*) are conjugated like **prendre**.")
            ], check: fill("Ils ___ le train. (prendre)", "prennent", "Double **n** with **ils**: **prennent**.", en: "They are taking the train.")),
            Page("Meals of the day", [
                .grid("Meal|English", ["le petit déjeuner|breakfast", "le déjeuner|lunch", "le goûter|afternoon snack", "le dîner|dinner"]),
                .ex(["Au petit déjeuner, je prends du café et des tartines.|For breakfast, I have coffee and slices of bread and butter.", "À midi, nous mangeons à la cantine.|At noon, we eat in the canteen.", "Bon appétit !|Enjoy your meal!"]),
                .tip("In Belgium, Switzerland and Quebec, **le déjeuner** is breakfast, **le dîner** is lunch and **le souper** is dinner.")
            ], check: choose("In France, « le déjeuner » is…", ["lunch", "breakfast", "dinner"], "Breakfast is the *little* lunch: **le petit déjeuner**."))
        ],
        words: [w("le pain", "bread"), w("le fromage", "cheese"), w("le beurre", "butter"), w("le lait", "milk"), w("la viande", "meat"), w("le poisson", "fish"), w("le poulet", "chicken"), w("l'œuf", "egg", .m, note: "Plural: les œufs. The f is silent in the plural."), w("les légumes", "vegetables", .m), w("la pomme", "apple"), w("la fraise", "strawberry"), w("le riz", "rice"), w("le sucre", "sugar"), w("le sel", "salt"), w("le vin", "wine"), w("le petit déjeuner", "breakfast")],
        reading: Reading("Qu'est-ce qu'on mange ?", intro: "Lucas and Manon plan dinner.", [
            "Manon|Qu'est-ce qu'on mange ce soir ?|What are we eating tonight?",
            "Lucas|Il y a du poulet et du riz.|There's chicken and rice.",
            "Manon|Je ne mange pas de viande, tu sais !|I don't eat meat, you know!",
            "Lucas|Ah oui, pardon. On a des œufs et du fromage. Une omelette ?|Oh yes, sorry. We have eggs and cheese. An omelette?",
            "Manon|Bonne idée ! Et avec ça, une salade de tomates.|Good idea! And with that, a tomato salad.",
            "Lucas|Il n'y a plus de tomates. Mais il y a beaucoup de carottes.|There aren't any tomatoes left. But there are lots of carrots.",
            "Manon|Parfait. Et comme dessert, des fraises avec un peu de sucre.|Perfect. And for dessert, strawberries with a little sugar.",
            "Lucas|Miam ! À table !|Yum! Dinner's ready!"
        ], questions: [
            choose("Pourquoi est-ce que Manon ne mange pas le poulet ?", ["Elle ne mange pas de viande.", "Elle n'a pas faim.", "Elle préfère le riz."]),
            choose("What do they make?", ["an omelette with a carrot salad", "chicken with rice", "a tomato salad"], "There are no tomatoes left, but plenty of carrots."),
            fill("Comme dessert, ils mangent des ___.", "fraises", en: "For dessert, they eat strawberries.")
        ]),
        exercises: [
            choose("Je bois ___ eau.", ["de l'", "de la", "du"], "**Eau** starts with a vowel."),
            choose("J'adore ___ chocolat.", ["le", "du", "de"], "After **adorer**, use the general article."),
            fill("Elle ne boit pas ___ vin.", "de", "**Du** becomes **de** after a negative.", en: "She doesn't drink wine."),
            fill("Vous ___ du café ? (boire)", "buvez", en: "Do you drink coffee?"),
            build("I'd like a kilo of apples.", "Je voudrais un kilo de pommes.", extra: ["des", "les"]),
            say("We eat bread and cheese.", "Nous mangeons du pain et du fromage.|On mange du pain et du fromage.", "Repeat the partitive in front of each noun."),
            say("I'm having a coffee. (use prendre)", "Je prends un café."),
            hear("Il y a trop de sel.", "There is too much salt.")
        ])

    static let shopping = Unit(
        12, "Je voudrais…", "Cafés, shops and prices", icon: "cart.fill",
        goals: ["Order politely", "Use vouloir, pouvoir and devoir", "Understand prices from 70 up"],
        pages: [
            Page("Want, can, must", [
                .grid("|vouloir|pouvoir|devoir", ["je|veux|peux|dois", "tu|veux|peux|dois", "il / elle / on|veut|peut|doit", "nous|voulons|pouvons|devons", "vous|voulez|pouvez|devez", "ils / elles|veulent|peuvent|doivent"], say: [0, 1]),
                .text("Another verb after them stays in the infinitive. In the negative, **ne … pas** goes around the first verb."),
                .ex(["Je veux partir.|I want to leave.", "Tu peux répéter ?|Can you repeat?", "Nous devons payer.|We have to pay.", "Je ne peux pas venir.|I can't come."])
            ], check: choose("Vous pouvez ___ ici.", ["payer", "payez", "payé"], "After **pouvoir**, use the infinitive.")),
            Page("Polite orders", [
                .text("**Je veux** sounds blunt in a shop. Use **je voudrais** (*I would like*) and add **s'il vous plaît**."),
                .ex(["Je voudrais une baguette, s'il vous plaît.|I'd like a baguette, please.", "Est-ce que je peux avoir la carte ?|Can I have the menu?", "L'addition, s'il vous plaît.|The bill, please.", "Vous désirez ?|What would you like?", "Et avec ceci ?|Anything else?", "C'est tout, merci.|That's all, thank you."]),
                .warning("**Un menu** is usually a fixed-price meal. The list of dishes is **la carte**.")
            ], check: choose("The politest way to order:", ["Je voudrais un thé, s'il vous plaît.", "Je veux un thé.", "Un thé !"])),
            Page("Numbers from 70", [
                .text("After 69, French does arithmetic. 70 is **60 + 10**, 80 is **4 × 20** and 90 is **4 × 20 + 10**."),
                .grid("Number|French", ["70|soixante-dix", "71|soixante et onze", "75|soixante-quinze", "80|quatre-vingts", "81|quatre-vingt-un", "90|quatre-vingt-dix", "99|quatre-vingt-dix-neuf", "100|cent", "200|deux cents", "250|deux cent cinquante", "1 000|mille"], say: [1]),
                .tip("Belgium and Switzerland say **septante** (70) and **nonante** (90). Much easier!")
            ], check: choose("*Quatre-vingt-douze* is…", ["92", "82", "72"], "4 × 20 + 12 = 92.", audio: "quatre-vingt-douze")),
            Page("Prices", [
                .ex(["Ça coûte combien ?|How much does it cost?", "C'est combien ?|How much is it?", "Ça fait douze euros cinquante.|That comes to twelve euros fifty.", "C'est trop cher.|It's too expensive.", "Vous acceptez la carte ?|Do you take cards?", "Je paie en espèces.|I'm paying in cash."]),
                .text("Prices use a comma where English uses a point: **12,50 €**. Say the word *euros* where the comma is.")
            ], check: choose("How do you say 3,80 €?", ["trois euros quatre-vingts", "trois virgule huit euros", "quatre-vingts euros trois"]))
        ],
        words: [w("vouloir", "to want"), w("pouvoir", "to be able to, can"), w("devoir", "to have to, must"), w("acheter", "to buy"), w("payer", "to pay"), w("cher", "expensive", note: "Feminine: chère"), w("le prix", "price"), w("l'addition", "bill (restaurant)", .f), w("la carte", "menu, card, map"), w("le serveur", "waiter"), w("la serveuse", "waitress"), w("une boisson", "a drink"), w("un verre", "a glass"), w("une bouteille", "a bottle"), w("le client", "customer"), w("ouvert", "open"), w("fermé", "closed")],
        reading: Reading("Au café", intro: "Two friends order at a café terrace.", [
            "Serveur|Bonjour, vous désirez ?|Hello, what would you like?",
            "Anna|Bonjour ! Je voudrais un café crème, s'il vous plaît.|Hello! I'd like a white coffee, please.",
            "Paul|Et pour moi, un jus d'orange et une part de tarte aux pommes.|And for me, an orange juice and a slice of apple tart.",
            "Serveur|Très bien. C'est tout ?|Very well. Is that all?",
            "Anna|Est-ce que je peux avoir aussi un verre d'eau ?|Can I also have a glass of water?",
            "Serveur|Bien sûr, madame.|Of course, madam.",
            "Paul|L'addition, s'il vous plaît. Ça fait combien ?|The bill, please. How much is it?",
            "Serveur|Ça fait quatorze euros soixante-dix.|That's fourteen euros seventy.",
            "Paul|Vous acceptez la carte ?|Do you take cards?",
            "Serveur|Oui, à partir de dix euros.|Yes, from ten euros."
        ], questions: [
            choose("Qu'est-ce que Paul mange ?", ["une part de tarte", "un croissant", "rien"]),
            choose("Ça fait combien ?", ["14,70 €", "14,60 €", "4,70 €"], "**Soixante-dix** is 70."),
            choose("Can Paul pay by card?", ["Yes, the bill is over 10 euros", "No, cash only", "Only if he orders more"])
        ]),
        exercises: [
            fill("Je ___ un croissant, s'il vous plaît.", "voudrais", "The polite form of **vouloir**.", en: "I would like a croissant, please."),
            fill("Nous ___ payer. (devoir)", "devons", en: "We have to pay."),
            fill("Ils ne ___ pas venir. (pouvoir)", "peuvent", en: "They can't come."),
            choose("How do you write 80?", ["quatre-vingts", "quatre-vingt", "huitante-dix"], "**Vingts** has an **-s** when nothing follows."),
            choose("How do you write 76?", ["soixante-seize", "soixante-dix-six", "septante-seize"], "60 + 16."),
            build("Can I have the bill, please?", "Est-ce que je peux avoir l'addition, s'il vous plaît ?", extra: ["veut"]),
            say("How much is it?", "C'est combien ?|Ça fait combien ?|Combien ça coûte ?|Ça coûte combien ?|Combien est-ce que ça coûte ?"),
            hear("Je ne peux pas venir.", "I can't come.")
        ])
}
