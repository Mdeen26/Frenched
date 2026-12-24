import Foundation

/// Longer texts for the Read tab, ordered by difficulty.
enum Stories {
    static let all: [Story] = [
        story("chat", "After unit 8", "cat.fill", Reading("Le chat de Madame Colette", intro: "A short story in the present tense.", [
            "|Madame Colette habite dans une petite maison bleue.|Madame Colette lives in a small blue house.",
            "|Elle a un chat noir. Il s'appelle Réglisse.|She has a black cat. His name is Réglisse (Liquorice).",
            "|Réglisse est gros, vieux et très paresseux.|Réglisse is fat, old and very lazy.",
            "|Le matin, il mange. Le soir, il mange aussi.|In the morning, he eats. In the evening, he eats too.",
            "|Un jour, Madame Colette cherche son chat. Il n'est pas dans la maison.|One day, Madame Colette looks for her cat. He isn't in the house.",
            "|« Réglisse ! Où es-tu ? » Pas de réponse.|“Réglisse! Where are you?” No answer.",
            "|Elle demande à son voisin, Monsieur Henri.|She asks her neighbour, Monsieur Henri.",
            "|« Un chat noir ? Oui, il est chez moi. Mais il s'appelle Prince ! »|“A black cat? Yes, he's at my place. But his name is Prince!”",
            "|« Prince ? Mais c'est mon chat ! »|“Prince? But he's my cat!”",
            "|« Il est ici tous les jours. Il mange du poisson à midi. »|“He's here every day. He eats fish at noon.”",
            "|Madame Colette regarde le chat. Le chat ferme les yeux.|Madame Colette looks at the cat. The cat closes his eyes.",
            "|Réglisse a deux maisons, deux noms et trois repas par jour. C'est un chat heureux.|Réglisse has two houses, two names and three meals a day. He is a happy cat."
        ], questions: [
            choose("Comment est Réglisse ?", ["gros et paresseux", "jeune et sportif", "petit et blanc"]),
            choose("Où est le chat ?", ["chez Monsieur Henri", "dans le jardin", "sous la table"]),
            choose("What is the cat's secret?", ["He has a second home where he gets lunch", "He is ill", "He belongs to nobody"]),
            fill("Chez Monsieur Henri, le chat s'appelle ___.", "Prince", en: "At Monsieur Henri's, the cat is called Prince.")
        ])),
        story("marche", "After unit 12", "basket.fill", Reading("Samedi au marché", intro: "Market day in a small town, with plenty of numbers and food.", [
            "|Tous les samedis, il y a un marché sur la place de l'église.|Every Saturday, there is a market on the church square.",
            "|Malik y va avec sa grand-mère, parce qu'elle connaît tout le monde.|Malik goes there with his grandmother, because she knows everybody.",
            "Le marchand|Bonjour, madame Benali ! Qu'est-ce que je vous donne aujourd'hui ?|Good morning, Mrs Benali! What can I get you today?",
            "Grand-mère|Deux kilos de tomates et une salade, s'il vous plaît.|Two kilos of tomatoes and a lettuce, please.",
            "Le marchand|Et avec ceci ? Les fraises sont délicieuses. Quatre euros la barquette.|Anything else? The strawberries are delicious. Four euros a punnet.",
            "Grand-mère|Quatre euros ! C'est cher.|Four euros! That's expensive.",
            "Le marchand|Pour vous, deux barquettes pour sept euros.|For you, two punnets for seven euros.",
            "Malik|On les prend, mamie ?|Shall we take them, Grandma?",
            "Grand-mère|D'accord, on les prend. Ça fait combien ?|OK, let's take them. How much is that?",
            "Le marchand|Ça fait quinze euros quatre-vingts.|That's fifteen euros eighty.",
            "|Sur le chemin de la maison, Malik porte le sac. Il est lourd.|On the way home, Malik carries the bag. It is heavy.",
            "|À la maison, la grand-mère ouvre le sac. « Malik, où sont les fraises ? »|At home, the grandmother opens the bag. “Malik, where are the strawberries?”",
            "|Malik ne répond pas. Il a la bouche rouge.|Malik doesn't answer. His mouth is red."
        ], questions: [
            choose("Quand est le marché ?", ["le samedi", "le dimanche", "tous les jours"]),
            choose("How much do two punnets cost?", ["7 €", "8 €", "4 €"]),
            choose("Le total est de…", ["15,80 €", "15,24 €", "5,80 €"]),
            choose("What happened to the strawberries?", ["Malik ate them", "The seller forgot them", "Grandmother gave them away"])
        ])),
        story("mail", "After unit 15", "envelope.fill", Reading("Un mail de Montréal", intro: "Practise reading a personal email.", [
            "|Objet : Mon nouvel appartement !|Subject: My new flat!",
            "|Salut Yann,|Hi Yann,",
            "|Comment vas-tu ? Moi, je suis très contente. J'habite maintenant à Montréal !|How are you? I'm very happy. I now live in Montreal!",
            "|Mon appartement est petit mais clair, au troisième étage. Il y a une chambre, un salon et une cuisine rouge.|My flat is small but bright, on the third floor. There is a bedroom, a living room and a red kitchen.",
            "|Ma voisine s'appelle Maude. Elle est québécoise et elle parle très vite. Je ne comprends pas toujours !|My neighbour is called Maude. She's a Quebecker and she speaks very fast. I don't always understand!",
            "|Le matin, je me lève à sept heures et je prends le métro pour aller au travail.|In the morning, I get up at seven and take the metro to go to work.",
            "|Je finis à dix-sept heures. Ensuite, je me promène ou je vais à la bibliothèque.|I finish at 5 p.m. Next, I go for a walk or go to the library.",
            "|Il fait très froid ici : moins quinze aujourd'hui ! Mais il y a du soleil.|It's very cold here: minus fifteen today! But it's sunny.",
            "|Quand est-ce que tu viens ? J'ai un canapé très confortable.|When are you coming? I have a very comfortable sofa.",
            "|Bises,|Kisses,",
            "|Anaïs|Anaïs"
        ], questions: [
            choose("Où est l'appartement ?", ["au troisième étage", "au rez-de-chaussée", "au deuxième étage"]),
            choose("Why does Anaïs not always understand Maude?", ["Maude speaks very fast", "Maude speaks English", "Maude is shy"]),
            choose("Quel temps fait-il ?", ["Il fait froid, mais il y a du soleil.", "Il pleut.", "Il fait chaud."]),
            choose("What is she suggesting in the last lines?", ["That Yann visit and sleep on the sofa", "That Yann buy a sofa", "That Yann find a job"])
        ])),
        story("train", "After unit 21", "tram.fill", Reading("Le mauvais train", intro: "A travel mishap told in the passé composé.", [
            "|Samedi dernier, Nora a décidé d'aller à Bordeaux pour voir son frère.|Last Saturday, Nora decided to go to Bordeaux to see her brother.",
            "|Elle est arrivée à la gare à neuf heures moins cinq, très en retard.|She arrived at the station at five to nine, very late.",
            "|Elle a couru, elle a trouvé un train sur le quai et elle est montée.|She ran, found a train on the platform and got on.",
            "|Dix minutes après, elle a demandé à un homme : « Ce train va bien à Bordeaux ? »|Ten minutes later, she asked a man: “This train does go to Bordeaux, doesn't it?”",
            "|L'homme a souri. « Non, madame. Ce train va à Strasbourg. »|The man smiled. “No, madam. This train goes to Strasbourg.”",
            "|Nora a téléphoné à son frère. Il n'a pas arrêté de rire.|Nora phoned her brother. He didn't stop laughing.",
            "|Elle est descendue au premier arrêt, dans une petite ville inconnue.|She got off at the first stop, in a small unknown town.",
            "|Elle n'a pas trouvé d'autre train avant le soir.|She didn't find another train before the evening.",
            "|Alors elle a visité la ville, elle a mangé dans un bon restaurant et elle a rencontré des gens sympathiques.|So she visited the town, ate in a good restaurant and met some nice people.",
            "|À vingt-deux heures, elle est enfin arrivée chez son frère.|At 10 p.m., she finally arrived at her brother's place.",
            "|« J'ai passé une excellente journée », a dit Nora. « La prochaine fois, je vais encore prendre le mauvais train ! »|“I had an excellent day,” said Nora. “Next time, I'm going to take the wrong train again!”"
        ], questions: [
            choose("Où va le premier train ?", ["à Strasbourg", "à Bordeaux", "à Paris"]),
            choose("Qu'est-ce que Nora a fait dans la petite ville ?", ["Elle a mangé au restaurant.", "Elle a dormi à l'hôtel.", "Elle a acheté une voiture."]),
            choose("À quelle heure est-elle arrivée chez son frère ?", ["à 22 h", "à 20 h", "à 8 h 55"]),
            fill("Elle est ___ au premier arrêt. (descendre)", "descendue", "**Être** verb with a feminine subject: add **-e**.", en: "She got off at the first stop.")
        ])),
        story("parapluie", "After unit 24", "umbrella.fill", Reading("Le parapluie jaune", intro: "A story that mixes imparfait and passé composé.", [
            "|C'était un lundi de novembre. Il pleuvait et tout était gris.|It was a Monday in November. It was raining and everything was grey.",
            "|Gabriel attendait le bus. Il n'avait pas de parapluie et il était de mauvaise humeur.|Gabriel was waiting for the bus. He had no umbrella and was in a bad mood.",
            "|Une vieille dame est arrivée avec un grand parapluie jaune.|An old lady arrived with a big yellow umbrella.",
            "|Elle l'a regardé et elle lui a dit : « Venez, il y a de la place pour deux. »|She looked at him and said to him: “Come, there's room for two.”",
            "|Ils ont parlé pendant dix minutes. La dame s'appelait Rose et elle avait quatre-vingt-dix ans.|They talked for ten minutes. The lady's name was Rose and she was ninety.",
            "|Quand elle était jeune, elle était danseuse à l'opéra.|When she was young, she was a dancer at the opera.",
            "|Le bus est arrivé. Gabriel est monté, mais la dame est restée dans la rue.|The bus arrived. Gabriel got on, but the lady stayed in the street.",
            "|« Vous ne prenez pas le bus ? » a demandé Gabriel.|“Aren't you taking the bus?” asked Gabriel.",
            "|« Oh non, j'habite en face. Je vous ai vu de ma fenêtre, et vous étiez tout mouillé. »|“Oh no, I live opposite. I saw you from my window, and you were all wet.”",
            "|Elle lui a donné le parapluie. « Donnez-le un jour à quelqu'un d'autre ! »|She gave him the umbrella. “Give it to somebody else one day!”",
            "|Le lendemain, il pleuvait encore. À l'arrêt de bus, une étudiante attendait sous la pluie.|The next day, it was raining again. At the bus stop, a student was waiting in the rain.",
            "|Gabriel a ouvert le parapluie jaune et il a souri.|Gabriel opened the yellow umbrella and smiled."
        ], questions: [
            choose("Quel temps faisait-il ?", ["Il pleuvait.", "Il neigeait.", "Il faisait beau."]),
            choose("Que faisait Rose quand elle était jeune ?", ["Elle était danseuse.", "Elle était étudiante.", "Elle était professeur."]),
            choose("Why did Rose come to the bus stop?", ["She saw Gabriel getting wet", "She was taking the bus", "She was meeting a student"]),
            choose("What will Gabriel probably do next?", ["Offer the umbrella to the student", "Take the umbrella home", "Look for Rose"], "Rose asked him to pass it on.")
        ]))
    ]

    private static func story(_ id: String, _ level: String, _ icon: String, _ reading: Reading) -> Story {
        var r = reading
        r.questions = reading.questions.enumerated().map { $1.withID("story.\(id).\($0)") }
        return Story(id: id, level: level, icon: icon, reading: r)
    }
}

/// Reference tables for the Sounds page.
enum Sounds {
    static let alphabet: [(letter: String, name: String)] = [
        ("A", "ah"), ("B", "bay"), ("C", "say"), ("D", "day"), ("E", "uh"), ("F", "eff"), ("G", "zhay"),
        ("H", "ash"), ("I", "ee"), ("J", "zhee"), ("K", "kah"), ("L", "ell"), ("M", "emm"), ("N", "enn"),
        ("O", "oh"), ("P", "pay"), ("Q", "kü"), ("R", "air"), ("S", "ess"), ("T", "tay"), ("U", "ü"),
        ("V", "vay"), ("W", "doo-bluh-vay"), ("X", "eeks"), ("Y", "ee-grek"), ("Z", "zed")
    ]

    struct Team: Identifiable {
        let spelling: String
        let hint: String
        let examples: [String]
        var id: String { spelling }
    }

    static let teams: [Team] = [
        Team(spelling: "é, er, ez", hint: "closed e, close to *ay*", examples: ["café", "parler", "vous parlez"]),
        Team(spelling: "è, ê, ai, ei", hint: "open e, as in *bet*", examples: ["mère", "fête", "maison", "neige"]),
        Team(spelling: "ou", hint: "*oo* as in *food*", examples: ["vous", "rouge", "bonjour"]),
        Team(spelling: "u", hint: "say *ee*, then round your lips", examples: ["tu", "rue", "salut"]),
        Team(spelling: "eu, œu", hint: "rounded *uh*", examples: ["deux", "bleu", "sœur"]),
        Team(spelling: "o, au, eau", hint: "*oh*", examples: ["vélo", "chaud", "gâteau"]),
        Team(spelling: "oi", hint: "*wa*", examples: ["moi", "trois", "froid"]),
        Team(spelling: "an, en, am, em", hint: "nasal *ah*", examples: ["enfant", "temps", "chambre"]),
        Team(spelling: "on, om", hint: "nasal *oh*", examples: ["maison", "nombre", "pont"]),
        Team(spelling: "in, ain, ein, im", hint: "nasal *eh*", examples: ["matin", "pain", "important"]),
        Team(spelling: "un, um", hint: "nasal *uh*; many speakers use the *in* sound", examples: ["lundi", "brun", "parfum"]),
        Team(spelling: "ch", hint: "*sh*", examples: ["chat", "chercher", "dimanche"]),
        Team(spelling: "gn", hint: "*ny* as in *canyon*", examples: ["montagne", "Espagne"]),
        Team(spelling: "ill, ail, eil", hint: "ends in a *y* sound", examples: ["fille", "travail", "soleil"]),
        Team(spelling: "g + e, i / j", hint: "soft, like the *s* in *measure*", examples: ["manger", "jeudi", "girafe"]),
        Team(spelling: "c + e, i / ç", hint: "*s*", examples: ["merci", "cent", "garçon"]),
        Team(spelling: "r", hint: "made at the back of the throat", examples: ["rouge", "Paris", "merci"]),
        Team(spelling: "s between vowels", hint: "*z*", examples: ["maison", "rose", "chaise"])
    ]
}
