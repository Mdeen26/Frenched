import Foundation

enum Stage4 {
    static let units: [Unit] = [nearFuture, perfectAvoir, perfectEtre, objects, comparing, imperfect]

    static let nearFuture = Unit(
        19, "Bientôt et tout juste", "Near future and recent past", icon: "calendar",
        goals: ["Say what you are going to do", "Say what you have just done", "Make, accept and refuse plans"],
        pages: [
            Page("Going to: aller + infinitive", [
                .text("Exactly like English *going to*: **aller** in the present, then an infinitive."),
                .grid("|Futur proche|Meaning", ["je|vais manger|I'm going to eat", "tu|vas manger|you're going to eat", "il / elle / on|va manger|he / she is going to eat", "nous|allons manger|we're going to eat", "vous|allez manger|you're going to eat", "ils / elles|vont manger|they're going to eat"], say: [0, 1]),
                .ex(["Je ne vais pas sortir ce soir.|I'm not going to go out tonight.", "On va se lever tôt demain.|We're going to get up early tomorrow.", "Il va y avoir un orage.|There's going to be a storm."])
            ], check: choose("Demain, nous allons ___ Paris.", ["visiter", "visitons", "visité"], "**Aller** is followed by an infinitive.")),
            Page("Just done: venir de + infinitive", [
                .text("**Venir de** + infinitive says that something happened a moment ago."),
                .ex(["Je viens de manger.|I have just eaten.", "Elle vient d'arriver.|She has just arrived.", "Nous venons de finir.|We have just finished."]),
                .tip("Remember: **venir de** looks back (*I come from doing*), **aller** looks forward (*I go to do*).")
            ], check: build("The train has just left.", "Le train vient de partir.", extra: ["va", "parti"])),
            Page("Invitations", [
                .ex(["Ça te dit d'aller au cinéma ?|Do you fancy going to the cinema?", "Tu veux venir avec nous ?|Do you want to come with us?", "Avec plaisir !|With pleasure!", "Volontiers !|Gladly!", "Désolé, je ne peux pas.|Sorry, I can't.", "Je suis pris ce soir.|I'm busy tonight. (man)", "Une autre fois, peut-être.|Another time, maybe."]),
                .text("Future time words: **ce soir** (*tonight*), **demain** (*tomorrow*), **après-demain** (*the day after tomorrow*), **dans deux jours** (*in two days*), **le mois prochain** (*next month*).")
            ], check: choose("Which answer is a yes?", ["Volontiers !", "Désolé, je suis pris.", "Une autre fois, peut-être."]))
        ],
        words: [w("bientôt", "soon"), w("ce soir", "tonight"), w("après-demain", "the day after tomorrow"), w("prochain", "next", note: "Feminine: prochaine"), w("le projet", "plan, project"), w("visiter", "to visit (a place)"), w("rendre visite à", "to visit (a person)"), w("inviter", "to invite"), w("oublier", "to forget"), w("désolé", "sorry"), w("avec plaisir", "with pleasure"), w("d'accord", "OK, agreed"), w("libre", "free, available"), w("occupé", "busy"), w("le rendez-vous", "appointment, date"), w("le cadeau", "present, gift")],
        reading: Reading("Une surprise pour Lucie", intro: "Friends plan a birthday party by phone.", [
            "Adam|Allô, Manon ? Tu es occupée ?|Hello, Manon? Are you busy?",
            "Manon|Non, je viens de rentrer. Pourquoi ?|No, I've just got home. Why?",
            "Adam|Samedi prochain, on va organiser une fête surprise pour Lucie.|Next Saturday, we're going to organise a surprise party for Lucie.",
            "Manon|Super ! Qu'est-ce que je peux faire ?|Great! What can I do?",
            "Adam|Karim va acheter les boissons et je vais préparer le repas.|Karim is going to buy the drinks and I'm going to prepare the meal.",
            "Manon|Alors moi, je vais faire un gâteau au chocolat.|Then I'm going to make a chocolate cake.",
            "Adam|Parfait. Mais attention, tu ne vas rien dire à Lucie !|Perfect. But be careful, don't say anything to Lucie!",
            "Manon|Promis ! Oh, elle vient de m'envoyer un message…|I promise! Oh, she's just sent me a message…"
        ], questions: [
            choose("Quand est la fête ?", ["samedi prochain", "ce soir", "demain"]),
            choose("Qui va acheter les boissons ?", ["Karim", "Adam", "Manon"]),
            choose("What had Manon just done when Adam called?", ["got home", "made a cake", "sent a message"], "**Je viens de rentrer.**")
        ]),
        exercises: [
            fill("Tu ___ travailler demain ?", "vas", en: "Are you going to work tomorrow?"),
            fill("Ils ___ de partir.", "viennent", "**Venir de** for the recent past.", en: "They have just left."),
            choose("Je ne vais pas ___.", ["dormir", "dors", "dormi"]),
            choose("*She has just eaten.*", ["Elle vient de manger.", "Elle va manger.", "Elle vient manger."], "Without **de**, *elle vient manger* means *she is coming to eat*."),
            build("We are going to visit a museum.", "Nous allons visiter un musée.", extra: ["visitons", "de"]),
            say("I'm going to buy a present.", "Je vais acheter un cadeau."),
            say("I have just arrived.", "Je viens d'arriver."),
            hear("On va se lever tôt.", "We're going to get up early.")
        ])

    static let perfectAvoir = Unit(
        20, "Hier, j'ai…", "The past with avoir", icon: "checkmark.seal.fill",
        goals: ["Build the passé composé with avoir", "Learn the common irregular participles", "Say what you did not do"],
        pages: [
            Page("How the passé composé works", [
                .text("To say what happened, use **avoir** in the present + a **past participle**. It covers both *I spoke* and *I have spoken*."),
                .grid("Infinitive|Rule|Participle", ["parler|-er to -é|parlé", "finir|-ir to -i|fini", "vendre|-re to -u|vendu"], say: [2]),
                .grid("|parler|Meaning", ["j'|ai parlé|I spoke", "tu|as parlé|you spoke", "il / elle / on|a parlé|he / she spoke, we spoke", "nous|avons parlé|we spoke", "vous|avez parlé|you spoke", "ils / elles|ont parlé|they spoke"], say: [0, 1])
            ], check: fill("Hier, nous avons ___ un film. (regarder)", "regardé", "**-er** becomes **-é**.", en: "Yesterday, we watched a film.", strict: true)),
            Page("Irregular participles", [
                .text("The most common verbs are irregular. Learn them in families that rhyme."),
                .grid("Ends in|Verb and participle|Meaning", ["-u|voir: vu|seen", "-u|boire: bu|drunk", "-u|lire: lu|read", "-u|pouvoir: pu|been able", "-u|vouloir: voulu|wanted", "-u|avoir: eu (say *ü*)|had", "-is|prendre: pris|taken", "-is|mettre: mis|put", "-it|dire: dit|said", "-it|écrire: écrit|written", "-ait|faire: fait|done, made", "-ert|ouvrir: ouvert|opened", "-é|être: été|been"], say: [1])
            ], check: choose("J'ai ___ un café.", ["pris", "prendu", "prené"], "**Prendre** gives **pris**.")),
            Page("Negatives and short adverbs", [
                .text("**Ne … pas** goes around **avoir**, not around the participle. Short adverbs such as **bien, déjà, beaucoup, trop** sit in the middle too."),
                .ex(["Je n'ai pas compris.|I didn't understand.", "Elle n'a rien mangé.|She didn't eat anything.", "Tu as déjà fini ?|Have you already finished?", "Nous avons bien dormi.|We slept well."]),
                .text("Past time words: **hier** (*yesterday*), **hier soir** (*last night*), **la semaine dernière** (*last week*), **il y a deux jours** (*two days ago*)."),
                .tip("With a length of time, **il y a** means *ago*: **il y a un an** is *a year ago*.")
            ], check: build("I didn't see the film.", "Je n'ai pas vu le film.", extra: ["voir", "ne"]))
        ],
        words: [w("hier soir", "last night, yesterday evening"), w("dernier", "last", note: "Feminine: dernière"), w("il y a deux jours", "two days ago"), w("déjà", "already"), w("trouver", "to find"), w("perdre", "to lose"), w("rencontrer", "to meet"), w("essayer", "to try"), w("comprendre", "to understand"), w("lire", "to read"), w("écrire", "to write"), w("une lettre", "a letter"), w("un musicien", "a musician"), w("un spectacle", "a show"), w("la soirée", "evening, party"), w("vite", "quickly")],
        reading: Reading("Une mauvaise journée", intro: "Benoît tells a friend about yesterday.", [
            "|Hier, j'ai passé une très mauvaise journée.|Yesterday, I had a very bad day.",
            "|Le matin, je n'ai pas entendu mon réveil et j'ai pris le bus en retard.|In the morning, I didn't hear my alarm and I caught the bus late.",
            "|Dans le bus, j'ai perdu mon téléphone.|On the bus, I lost my phone.",
            "|À midi, il a plu et je n'ai pas trouvé mon parapluie.|At noon, it rained and I couldn't find my umbrella.",
            "|L'après-midi, j'ai eu une réunion de trois heures !|In the afternoon, I had a three-hour meeting!",
            "|Mais le soir, une femme a appelé chez moi : elle a trouvé mon téléphone.|But in the evening, a woman called my home: she found my phone.",
            "|Nous avons bu un café ensemble. Finalement, j'ai bien fini la journée.|We had a coffee together. In the end, I finished the day well."
        ], questions: [
            choose("Où est-ce que Benoît a perdu son téléphone ?", ["dans le bus", "au bureau", "au café"]),
            choose("Why was Benoît late?", ["He didn't hear his alarm", "It rained", "He had a meeting"]),
            choose("Qui a trouvé le téléphone ?", ["une femme", "un collègue", "Benoît"])
        ]),
        exercises: [
            fill("J'ai ___ mes devoirs. (finir)", "fini", en: "I finished my homework."),
            fill("Elle a ___ une lettre. (écrire)", "écrit", en: "She wrote a letter."),
            fill("Vous ___ bien dormi ?", "avez", en: "Did you sleep well?"),
            choose("Ils ont ___ leur voiture.", ["vendu", "vendé", "vendi"], "**-re** becomes **-u**."),
            choose("*three days ago*", ["il y a trois jours", "trois jours passés", "avant trois jours"]),
            say("I didn't understand.", "Je n'ai pas compris."),
            say("We ate a pizza yesterday. (nous)", "Nous avons mangé une pizza hier.|Hier, nous avons mangé une pizza."),
            hear("Tu as déjà vu ce film ?", "Have you already seen this film?")
        ])

    static let perfectEtre = Unit(
        21, "Je suis allé…", "The past with être", icon: "suitcase.fill",
        goals: ["Know which verbs take être", "Make the participle agree", "Tell a story about a trip"],
        pages: [
            Page("The être verbs", [
                .text("A small group of verbs, mostly of movement or change of state, use **être** instead of **avoir**. Learn them in pairs."),
                .grid("Verb (participle)|Opposite", ["aller (allé): go|venir (venu): come", "arriver (arrivé): arrive|partir (parti): leave", "entrer (entré): go in|sortir (sorti): go out", "monter (monté): go up|descendre (descendu): go down", "naître (né): be born|mourir (mort): die", "rester (resté): stay|tomber (tombé): fall", "retourner (retourné): go back|rentrer (rentré): go home"], say: []),
                .text("Their relatives behave the same way: **revenir** (*come back*), **devenir** (*become*), **repartir** (*leave again*)."),
                .ex(["Je suis allé au marché.|I went to the market. (man)", "Il est né en 1998.|He was born in 1998.", "Nous sommes restés à la maison.|We stayed at home."])
            ], check: choose("Il ___ tombé dans la rue.", ["est", "a", "ait"], "**Tomber** takes **être**.")),
            Page("Agreement with the subject", [
                .text("With **être**, the participle behaves like an adjective. Add **-e** for feminine, **-s** for plural."),
                .grid("Subject|Example", ["one man|Il est allé.", "one woman|Elle est allée.", "men or a mixed group|Ils sont allés.", "women|Elles sont allées."], say: [1]),
                .text("You cannot hear the difference in **allé, allée, allés, allées**, so this is a spelling skill. You *can* hear it in **mort / morte**."),
                .warning("With **avoir**, do not agree with the subject: **Elle a mangé**, never ~~Elle a mangée~~.")
            ], check: fill("Ma mère est ___ hier. (arriver)", "arrivée", "A woman, so add **-e**.", en: "My mother arrived yesterday.")),
            Page("Reflexive verbs in the past", [
                .text("All reflexive verbs take **être**. The pronoun stays in front of it."),
                .ex(["Je me suis levé à sept heures.|I got up at seven. (man)", "Elle s'est couchée tard.|She went to bed late.", "Nous nous sommes promenés.|We went for a walk.", "Ils ne se sont pas réveillés.|They didn't wake up."]),
                .tip("When a direct object follows, there is no agreement: **Elle s'est lavé les mains** (*she washed her hands*).")
            ], check: choose("Léa s'___ habillée vite.", ["est", "a", "es"], "Reflexive verbs always take **être**."))
        ],
        words: [w("arriver", "to arrive, to happen"), w("entrer", "to go in, to enter"), w("monter", "to go up"), w("descendre", "to go down, to get off"), w("rester", "to stay"), w("tomber", "to fall"), w("rentrer", "to go home, to come back"), w("naître", "to be born"), w("mourir", "to die"), w("devenir", "to become"), w("l'aéroport", "airport", .m), w("la montre", "watch"), w("un souvenir", "a memory, a souvenir"), w("le monde", "world, people"), w("seul", "alone"), w("fatigant", "tiring")],
        reading: Reading("Un week-end à Strasbourg", intro: "Élodie writes to her grandmother.", [
            "|Chère mamie,|Dear Grandma,",
            "|Le week-end dernier, je suis allée à Strasbourg avec Thomas.|Last weekend, I went to Strasbourg with Thomas.",
            "|Nous sommes partis vendredi soir et nous sommes arrivés à minuit.|We left on Friday evening and arrived at midnight.",
            "|Samedi, nous avons visité la cathédrale. Thomas est monté en haut, mais moi, je suis restée en bas !|On Saturday, we visited the cathedral. Thomas went up to the top, but I stayed at the bottom!",
            "|Ensuite, nous nous sommes promenés près de la rivière et nous avons mangé une tarte flambée.|Next, we walked near the river and ate a tarte flambée.",
            "|Dimanche, Thomas est tombé de son vélo, mais ce n'est pas grave.|On Sunday, Thomas fell off his bike, but it's nothing serious.",
            "|Nous sommes rentrés dimanche soir, fatigués mais heureux.|We came home on Sunday evening, tired but happy.",
            "|Je t'embrasse, Élodie|Love, Élodie"
        ], questions: [
            choose("Quand sont-ils arrivés à Strasbourg ?", ["à minuit", "samedi matin", "dimanche soir"]),
            choose("Qui est monté en haut de la cathédrale ?", ["Thomas", "Élodie", "Élodie et Thomas"]),
            choose("Why « allée » but « rentrés »?", ["Élodie alone is feminine; a mixed pair is masculine plural", "Rentrer is irregular", "One of them is a mistake"])
        ]),
        exercises: [
            fill("Elles sont ___ hier soir. (partir)", "parties", "Feminine plural: **-es**.", en: "They (women) left last night."),
            fill("Il est ___ à la maison. (rester)", "resté", en: "He stayed at home.", strict: true),
            fill("Je ___ né en mai.", "suis", "**Naître** takes **être**.", en: "I was born in May."),
            choose("Elle ___ mangé au restaurant.", ["a", "est", "s'est"], "**Manger** takes **avoir**."),
            choose("Ils se ___ couchés tard.", ["sont", "ont", "son"]),
            build("My sister went to Paris.", "Ma sœur est allée à Paris.", extra: ["a", "allé"]),
            say("They (men) arrived at noon.", "Ils sont arrivés à midi."),
            hear("Nous sommes restés trois jours.", "We stayed for three days.")
        ])

    static let objects = Unit(
        22, "Je le vois", "Object pronouns", icon: "gift.fill",
        goals: ["Replace nouns with le, la, les", "Use lui and leur for people", "Put pronouns in the right place"],
        pages: [
            Page("Him, her, it, them", [
                .text("A direct object pronoun replaces a person or thing you have already mentioned. In French it goes **before the verb**."),
                .grid("Pronoun|Meaning", ["me, m'|me", "te, t'|you", "le, l'|him, it", "la, l'|her, it", "nous|us", "vous|you", "les|them"]),
                .ex(["Tu vois Paul ? Oui, je le vois.|Do you see Paul? Yes, I see him.", "Cette robe ? Je l'adore !|This dress? I love it!", "Mes clés ? Je les cherche.|My keys? I'm looking for them."])
            ], check: choose("Tu connais Sophie ? Oui, je ___ connais.", ["la", "le", "lui"], "**Sophie** is a direct object, feminine.")),
            Page("To him, to her: lui and leur", [
                .text("Some French verbs give or say something **à** someone. The person is then an indirect object: **lui** (*to him, to her*) or **leur** (*to them*)."),
                .ex(["Je téléphone à ma mère. Je lui téléphone.|I phone my mother. I phone her.", "Il parle à ses amis. Il leur parle.|He talks to his friends. He talks to them.", "Tu me donnes ton numéro ?|Will you give me your number?"]),
                .text("Common verbs with **à**: **parler à, téléphoner à, donner à, demander à, répondre à, écrire à, dire à**."),
                .warning("This **leur** never takes an **-s**: **je leur parle**. The possessive does: **leurs enfants**.")
            ], check: choose("Je téléphone à mes parents. Je ___ téléphone.", ["leur", "les", "leurs"], "**Téléphoner à** takes an indirect object.")),
            Page("Where do they go?", [
                .grid("Sentence type|Example", ["negative|Je ne le vois pas.", "verb + infinitive|Je vais l'acheter.", "passé composé|Je l'ai trouvé.", "positive command|Regarde-le !", "negative command|Ne le regarde pas !"], say: [1]),
                .tip("With two verbs, the pronoun sticks to the verb it belongs to: *to buy it* is **l'acheter**."),
                .text("In positive commands, **me** becomes **moi**: **Donnez-moi une baguette**, **écoute-moi**.")
            ], check: build("I'm not buying it.", "Je ne l'achète pas.", extra: ["le", "n'"])),
            Page("En: some of it", [
                .text("**En** replaces **du, de la, des** + noun, or a noun after a number or quantity."),
                .ex(["Tu veux du thé ? Oui, j'en veux.|Do you want some tea? Yes, I want some.", "Vous avez des enfants ? Oui, j'en ai deux.|Do you have children? Yes, I have two.", "Il n'y en a plus.|There isn't any left."]),
                .warning("English can say *I have two*. French must add **en**: **J'en ai deux**.")
            ], check: choose("Tu as des frères ? Oui, j'___ ai trois.", ["en", "y", "les"], "A number needs **en**."))
        ],
        words: [w("chercher", "to look for"), w("donner", "to give"), w("demander", "to ask"), w("téléphoner à", "to phone"), w("envoyer", "to send"), w("aider", "to help"), w("montrer", "to show"), w("prêter", "to lend"), w("remercier", "to thank"), w("rendre", "to give back"), w("le numéro", "number"), w("un message", "a message"), w("quelqu'un", "somebody"), w("quelque chose", "something"), w("chaque", "each"), w("autre", "other")],
        reading: Reading("Le cadeau de papa", intro: "Two sisters look for a present.", [
            "Eva|C'est bientôt l'anniversaire de papa. Qu'est-ce qu'on lui offre ?|It's Dad's birthday soon. What shall we give him?",
            "Lina|Un livre ? Il adore les romans policiers.|A book? He loves crime novels.",
            "Eva|Il en a déjà deux cents ! Une montre, peut-être ?|He already has two hundred! A watch, maybe?",
            "Lina|Regarde celle-ci. Je la trouve très belle.|Look at this one. I think it's very beautiful.",
            "Eva|Oui, mais elle est chère. On peut demander à Hugo de nous aider.|Yes, but it's expensive. We can ask Hugo to help us.",
            "Lina|Je lui envoie un message. Voilà, il répond : « D'accord ! »|I'll send him a message. There, he's answering: “OK!”",
            "Eva|Super. On l'achète !|Great. Let's buy it!",
            "Vendeuse|Je vous fais un paquet cadeau ?|Shall I gift-wrap it for you?"
        ], questions: [
            choose("Pourquoi ne choisissent-elles pas un livre ?", ["Leur père en a déjà beaucoup.", "Leur père n'aime pas lire.", "Les livres sont trop chers."]),
            choose("In « Je lui envoie un message », who is « lui »?", ["Hugo", "their father", "the shop assistant"]),
            choose("In « On l'achète », what is « l' »?", ["the watch", "the book", "the message"])
        ]),
        exercises: [
            choose("Ce livre ? Je ___ lis.", ["le", "la", "lui"]),
            choose("Il écrit à Marie. Il ___ écrit.", ["lui", "la", "l'"], "**Écrire à** takes an indirect object. **Lui** works for a man or a woman."),
            fill("Tu veux du gâteau ? Oui, j'___ veux.", "en", en: "Do you want some cake? Yes, I want some."),
            fill("Mes lunettes ? Je ___ cherche.", "les", en: "My glasses? I'm looking for them."),
            build("I'm going to help you. (tu)", "Je vais t'aider.", extra: ["te", "aide"]),
            say("I don't know him. (use connaître)", "Je ne le connais pas."),
            say("Give me the key, please. (vous)", "Donnez-moi la clé, s'il vous plaît.|Donnez-moi la clef, s'il vous plaît."),
            hear("Je leur téléphone chaque semaine.", "I phone them every week.")
        ])

    static let comparing = Unit(
        23, "Plus ou moins", "Comparisons and clothes", icon: "tshirt.fill",
        goals: ["Compare people and things", "Say the best and the most", "Shop for clothes"],
        pages: [
            Page("More, less, as", [
                .grid("Pattern|Example|Meaning", ["plus … que|Paul est plus grand que Luc.|Paul is taller than Luc.", "moins … que|Ce pull est moins cher que l'autre.|This jumper is less expensive than the other.", "aussi … que|Elle est aussi drôle que toi.|She is as funny as you."], say: [1]),
                .text("The adjective still agrees with its noun: **Marie est plus grande que Paul**. **Que** becomes **qu'** before a vowel."),
                .text("To compare amounts, use **plus de, moins de, autant de** + noun."),
                .ex(["J'ai plus de temps que toi.|I have more time than you.", "Il y a autant de filles que de garçons.|There are as many girls as boys."])
            ], check: choose("Julie est ___ grande que sa sœur. (as tall as)", ["aussi", "autant", "plus"], "Use **aussi** with adjectives, **autant de** with nouns.")),
            Page("Better and best", [
                .text("**Bon** and **bien** do not use **plus**. Keep adjective and adverb apart."),
                .grid("Basic|Better|Best", ["bon|meilleur|le meilleur", "bonne|meilleure|la meilleure", "bien|mieux|le mieux"], say: [0, 1, 2]),
                .ex(["Ce pain est meilleur.|This bread is better.", "Elle chante mieux que moi.|She sings better than me.", "C'est le meilleur restaurant de la ville.|It's the best restaurant in town."]),
                .tip("If it describes a noun, use **meilleur**. If it describes a verb, use **mieux**.")
            ], check: choose("Tu parles français ___ que moi.", ["mieux", "meilleur", "plus bien"], "It describes the verb **parler**.")),
            Page("The most", [
                .text("Put **le, la, les** before **plus** or **moins**. Then use **de** where English says *in*."),
                .ex(["C'est la plus belle ville du monde.|It's the most beautiful city in the world.", "Voici le train le plus rapide de France.|This is the fastest train in France."]),
                .text("If the adjective normally follows the noun, repeat the article: **le film le plus intéressant**.")
            ], check: build("It's the biggest shop in town.", "C'est le plus grand magasin de la ville.", extra: ["dans", "que"])),
            Page("In a clothes shop", [
                .ex(["Je peux vous aider ?|Can I help you?", "Je cherche une chemise bleue.|I'm looking for a blue shirt.", "Quelle taille faites-vous ?|What size are you?", "Je fais du trente-huit.|I'm a 38.", "Est-ce que je peux l'essayer ?|Can I try it on?", "C'est trop grand.|It's too big.", "Ça vous va très bien !|It suits you very well!"]),
                .warning("**Un pantalon** and **un jean** are singular: one pair of trousers is **un pantalon**. Shoe size is **la pointure**.")
            ], check: choose("*It suits you* (vous) is…", ["Ça vous va bien.", "Ça vous allez bien.", "Vous allez bien."], "The subject is **ça**, so the verb is **va**."))
        ],
        words: [w("les vêtements", "clothes", .m), w("la chemise", "shirt"), w("le pantalon", "trousers"), w("la robe", "dress"), w("la jupe", "skirt"), w("le pull", "jumper"), w("le manteau", "coat"), w("les chaussures", "shoes", .f), w("le chapeau", "hat"), w("la taille", "size, waist"), w("porter", "to wear, to carry"), w("meilleur", "better, best (with a noun)"), w("mieux", "better (with a verb)"), w("moins", "less"), w("autant", "as much, as many"), w("les soldes", "sales", .m)],
        reading: Reading("Les soldes", intro: "Inès and her friend are shopping in the January sales.", [
            "Inès|Regarde ce manteau ! Il est plus joli que le noir.|Look at this coat! It's prettier than the black one.",
            "Fatou|Oui, mais il est aussi plus cher. Le noir est à moitié prix.|Yes, but it's also more expensive. The black one is half price.",
            "Inès|C'est vrai. Je vais l'essayer. Alors ?|That's true. I'm going to try it on. Well?",
            "Fatou|Il est trop grand. Demande une taille plus petite.|It's too big. Ask for a smaller size.",
            "Inès|Pardon, vous avez ce manteau en trente-six ?|Excuse me, do you have this coat in a 36?",
            "Vendeur|C'est le dernier, madame. Mais j'ai ce modèle gris, moins long.|It's the last one, madam. But I have this grey one, not as long.",
            "Fatou|Il te va mieux que l'autre !|It suits you better than the other one!",
            "Inès|Et c'est le moins cher des trois. Je le prends !|And it's the cheapest of the three. I'll take it!"
        ], questions: [
            choose("What is wrong with the black coat?", ["It's too big", "It's too expensive", "It's too long"]),
            choose("Quel manteau est-ce qu'Inès achète ?", ["le gris", "le noir", "le premier"]),
            choose("Le manteau gris est…", ["le moins cher", "le plus cher", "aussi cher que le noir"])
        ]),
        exercises: [
            fill("Ma valise est plus lourde ___ ta valise.", "que", en: "My suitcase is heavier than your suitcase."),
            fill("Cette pizza est ___ que l'autre. (bon)", "meilleure", "**Pizza** is feminine: **meilleure**.", en: "This pizza is better than the other."),
            choose("Il a ___ livres que moi. (as many)", ["autant de", "aussi", "autant"], "With a noun, use **autant de**."),
            choose("C'est la plus belle plage ___ pays.", ["du", "dans le", "que"], "After a superlative, *in* is **de**."),
            build("My brother is younger than me.", "Mon frère est plus jeune que moi.", extra: ["je", "de"]),
            say("I'm looking for a black dress.", "Je cherche une robe noire."),
            say("She sings better than me.", "Elle chante mieux que moi."),
            hear("Ces chaussures sont trop petites.", "These shoes are too small.")
        ])

    static let imperfect = Unit(
        24, "Quand j'étais petit", "The imperfect, health and storytelling", icon: "heart.text.square.fill",
        goals: ["Describe how things used to be", "Choose between imparfait and passé composé", "Explain what hurts"],
        pages: [
            Page("Forming the imparfait", [
                .text("Take the **nous** form of the present, remove **-ons** and add these endings: **nous parlons** gives **parl-**."),
                .grid("|parler|Meaning", ["je|parlais|I used to speak, I was speaking", "tu|parlais|you used to speak", "il / elle / on|parlait|he / she used to speak", "nous|parlions|we used to speak", "vous|parliez|you used to speak", "ils / elles|parlaient|they used to speak"], say: [0, 1]),
                .text("The only irregular stem is **être**: **ét-**, giving **j'étais**, **c'était** (*it was*)."),
                .ex(["J'avais un chien.|I used to have a dog.", "Il faisait froid.|It was cold.", "C'était super !|It was great!", "Il y avait beaucoup de monde.|There were a lot of people."])
            ], check: fill("Quand j'___ petit, j'habitais à Nice. (être)", "étais", "**Être** has the stem **ét-**.", en: "When I was little, I lived in Nice.")),
            Page("Imparfait or passé composé?", [
                .grid("Imparfait|Passé composé", ["background, description|one completed event", "habit: used to do|happened once, or a set number of times", "was doing|did, at that moment"], say: []),
                .ex(["Je dormais quand tu as téléphoné.|I was sleeping when you phoned.", "Il pleuvait, alors nous sommes restés à la maison.|It was raining, so we stayed at home.", "Tous les étés, on allait à la mer. En 2015, on est allés en Italie.|Every summer, we went to the seaside. In 2015, we went to Italy."]),
                .tip("Think of a film: the imparfait paints the set, the passé composé moves the action forward.")
            ], check: choose("Je regardais la télé quand le téléphone ___.", ["a sonné", "sonnait", "sonne"], "The ringing is the sudden event.")),
            Page("What hurts?", [
                .text("Use **avoir mal à** + a part of the body. French uses **le, la, les**, not *my*."),
                .ex(["J'ai mal à la tête.|I have a headache.", "Il a mal au ventre.|He has a stomach ache.", "Elle a mal aux dents.|She has toothache.", "Je suis malade.|I am ill.", "Je me sens mieux.|I feel better.", "J'ai de la fièvre.|I have a temperature."]),
                .text("To give advice: **Tu devrais te reposer** (*you should rest*), **Il faut boire de l'eau** (*you need to drink water*). **Il faut** + infinitive means *it is necessary to*."),
                .warning("In an emergency in Europe, call **112**. In France, **le 15** reaches the ambulance service.")
            ], check: choose("J'ai mal ___ dos.", ["au", "à mon", "le"], "**Le dos**: à + le = **au**."))
        ],
        words: [w("la tête", "head"), w("le bras", "arm"), w("la jambe", "leg"), w("la main", "hand"), w("le pied", "foot"), w("le dos", "back"), w("le ventre", "stomach, belly"), w("la gorge", "throat"), w("malade", "ill"), w("la santé", "health"), w("un médicament", "a medicine"), w("la pharmacie", "pharmacy"), w("l'enfance", "childhood", .f), w("autrefois", "in the past"), w("pendant", "during, for"), w("soudain", "suddenly")],
        reading: Reading("Souvenirs d'enfance", intro: "A grandfather remembers, using both past tenses.", [
            "|Quand j'étais petit, nous habitions dans un village près de la mer.|When I was little, we lived in a village near the sea.",
            "|Mon père était boulanger et ma mère travaillait à l'école.|My father was a baker and my mother worked at the school.",
            "|Nous n'avions pas de télévision, mais nous jouions dehors tous les jours.|We didn't have a television, but we played outside every day.",
            "|Un soir d'hiver, il faisait très froid et je lisais dans ma chambre.|One winter evening, it was very cold and I was reading in my bedroom.",
            "|Soudain, j'ai entendu un bruit. J'ai ouvert la porte.|Suddenly, I heard a noise. I opened the door.",
            "|Un petit chien noir attendait dans la neige. Il avait mal à la patte.|A little black dog was waiting in the snow. Its paw hurt.",
            "|Ma mère l'a soigné et il est resté avec nous pendant quinze ans.|My mother looked after it and it stayed with us for fifteen years.",
            "|C'était mon meilleur ami.|It was my best friend."
        ], questions: [
            choose("Que faisait le père ?", ["Il était boulanger.", "Il travaillait à l'école.", "Il était médecin."]),
            choose("Qu'est-ce que le garçon a trouvé ?", ["un chien", "un chat", "une lettre"]),
            choose("Why « je lisais » but « j'ai entendu »?", ["Reading was in progress, the noise interrupted it", "Lire has no passé composé", "They are interchangeable"])
        ]),
        exercises: [
            fill("Nous ___ au football tous les samedis. (jouer)", "jouions", "Imparfait for a habit: **-ions**.", en: "We used to play football every Saturday."),
            fill("Il ___ beau hier. (faire)", "faisait", en: "The weather was nice yesterday."),
            choose("Avant, elle ___ les cheveux longs.", ["avait", "a eu", "ait"], "A description in the past."),
            choose("Hier, je ___ au cinéma une fois.", ["suis allé", "allais", "vais"], "A single completed event."),
            choose("Elle a mal ___ dents.", ["aux", "à les", "des"]),
            build("I was sleeping when he arrived.", "Je dormais quand il est arrivé.", extra: ["a", "dormi"]),
            say("I have a headache.", "J'ai mal à la tête."),
            hear("C'était une belle journée.", "It was a beautiful day.")
        ])
}
