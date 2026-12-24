import Foundation

enum Stage3 {
    static let units: [Unit] = [time, routine, home, otherVerbs, weather, travel]

    static let time = Unit(
        13, "Quelle heure est-il ?", "Time, days and dates", icon: "clock.fill",
        goals: ["Tell the time", "Name days, months and seasons", "Say and write dates"],
        pages: [
            Page("Telling the time", [
                .text("Start with **il est**, then the hour and the word **heure(s)**. The word *heures* is never left out."),
                .grid("Time|French", ["1:00|Il est une heure.", "3:00|Il est trois heures.", "3:10|Il est trois heures dix.", "3:15|Il est trois heures et quart.", "3:30|Il est trois heures et demie.", "3:45|Il est quatre heures moins le quart.", "3:50|Il est quatre heures moins dix.", "12:00|Il est midi.", "0:00|Il est minuit."], say: [1]),
                .text("Timetables use the 24-hour clock: **15 h 30** is read **quinze heures trente**. French writes an **h**, not a colon."),
                .ex(["Le train part à quelle heure ?|What time does the train leave?", "Le film commence à vingt heures.|The film starts at 8 p.m."])
            ], check: choose("*Cinq heures moins le quart* is…", ["4:45", "5:15", "5:45"], "Five o'clock *minus* a quarter.", audio: "Il est cinq heures moins le quart.")),
            Page("Days of the week", [
                .grid("French|English", ["lundi|Monday", "mardi|Tuesday", "mercredi|Wednesday", "jeudi|Thursday", "vendredi|Friday", "samedi|Saturday", "dimanche|Sunday"]),
                .text("Days take a small letter. With **le**, the meaning becomes *every*."),
                .ex(["Je travaille lundi.|I'm working on Monday. (this Monday)", "Je travaille le lundi.|I work on Mondays. (every week)"]),
                .warning("There is no word for *on*: just say **lundi**, never ~~sur lundi~~.")
            ], check: choose("*I play tennis on Saturdays.*", ["Je joue au tennis le samedi.", "Je joue au tennis samedi.", "Je joue au tennis sur samedi."], "**Le samedi** means every Saturday.")),
            Page("Months and dates", [
                .grid("Months|Season", ["décembre, janvier, février|l'hiver (winter)", "mars, avril, mai|le printemps (spring)", "juin, juillet, août|l'été (summer)", "septembre, octobre, novembre|l'automne (autumn)"]),
                .text("Say **le** + number + month. Only the first of the month is special: **le premier**."),
                .ex(["Quelle est la date aujourd'hui ?|What is the date today?", "Nous sommes le 14 juillet.|It is 14 July.", "le 1er mai (le premier mai)|1 May", "Mon anniversaire est le 3 août.|My birthday is on 3 August.", "en janvier, en été|in January, in summer"]),
                .tip("Use **en** with months and seasons, except **au printemps**.")
            ], check: choose("How do you say *on 1 June*?", ["le premier juin", "le un juin", "en premier juin"], "Use **premier** for the first only.")),
            Page("Useful time words", [
                .grid("French|English", ["hier|yesterday", "aujourd'hui|today", "demain|tomorrow", "le matin|the morning, in the morning", "l'après-midi|the afternoon", "le soir|the evening", "la nuit|the night", "la semaine prochaine|next week", "la semaine dernière|last week"]),
                .ex(["à huit heures du matin|at 8 in the morning", "Je suis en retard !|I'm late!", "Elle est toujours à l'heure.|She is always on time.", "Il est tôt. / Il est tard.|It's early. / It's late."])
            ], check: choose("You arrive 20 minutes after the start. You are…", ["en retard", "à l'heure", "en avance"], "**En avance** is the opposite: early."))
        ],
        words: [w("l'heure", "hour, time", .f), w("midi", "noon"), w("minuit", "midnight"), w("le jour", "day"), w("la semaine", "week"), w("le mois", "month"), w("l'année", "year", .f), w("aujourd'hui", "today"), w("hier", "yesterday"), w("demain", "tomorrow"), w("le matin", "morning"), w("le soir", "evening"), w("l'anniversaire", "birthday", .m), w("le printemps", "spring"), w("l'été", "summer", .m), w("l'hiver", "winter", .m), w("en retard", "late")],
        reading: Reading("Un rendez-vous difficile", intro: "Two busy friends look for a free evening.", [
            "Sarah|On va au cinéma cette semaine ? Tu es libre mardi ?|Shall we go to the cinema this week? Are you free on Tuesday?",
            "Omar|Non, le mardi, j'ai un cours de piano. Jeudi soir ?|No, on Tuesdays I have a piano lesson. Thursday evening?",
            "Sarah|Jeudi, je travaille jusqu'à vingt heures. Vendredi ?|On Thursday, I work until 8 p.m. Friday?",
            "Omar|Vendredi, c'est l'anniversaire de ma mère.|Friday is my mother's birthday.",
            "Sarah|Alors samedi ! Le film commence à dix-neuf heures quinze.|Saturday, then! The film starts at 7:15 p.m.",
            "Omar|Parfait. Rendez-vous à sept heures moins le quart devant le cinéma ?|Perfect. Shall we meet at a quarter to seven in front of the cinema?",
            "Sarah|D'accord. Et ne sois pas en retard !|OK. And don't be late!"
        ], questions: [
            choose("Quand vont-ils au cinéma ?", ["samedi", "vendredi", "jeudi"]),
            choose("What time do they meet?", ["6:45 p.m.", "7:15 p.m.", "7:45 p.m."], "**Sept heures moins le quart** is 6:45."),
            choose("What does Omar do every Tuesday?", ["He has a piano lesson", "He works late", "He visits his mother"], "**Le mardi** means every Tuesday.")
        ]),
        exercises: [
            fill("Il est deux heures et ___. (2:30)", "demie", en: "It is half past two."),
            choose("**16 h 20** is…", ["4:20 p.m.", "6:20 p.m.", "4:20 a.m."]),
            fill("lundi, mardi, ___, jeudi", "mercredi", en: "Monday, Tuesday, Wednesday, Thursday"),
            fill("juin, juillet, ___, septembre", "août", "The **û** has a circumflex. Say *oot*.", en: "June, July, August, September"),
            build("The train leaves at noon.", "Le train part à midi.", extra: ["est", "heures"]),
            say("What time is it?", "Quelle heure est-il ?|Il est quelle heure ?"),
            say("My birthday is in April.", "Mon anniversaire est en avril.|C'est en avril, mon anniversaire."),
            hear("Je travaille le samedi.", "I work on Saturdays.")
        ])

    static let routine = Unit(
        14, "Ma journée", "Daily routine and reflexive verbs", icon: "sun.horizon.fill",
        goals: ["Conjugate reflexive verbs", "Describe your day in order", "Say how often you do things"],
        pages: [
            Page("Verbs with se", [
                .text("When you do something to yourself, French adds a reflexive pronoun. The dictionary form starts with **se**: **se lever** (*to get up*), **se laver** (*to wash*)."),
                .grid("|se lever|Meaning", ["je|me lève|I get up", "tu|te lèves|you get up", "il / elle / on|se lève|he / she gets up, we get up", "nous|nous levons|we get up", "vous|vous levez|you get up", "ils / elles|se lèvent|they get up"], say: [0, 1]),
                .text("Before a vowel or silent **h**: **m'**, **t'**, **s'**. For example, **je m'habille** (*I get dressed*)."),
                .tip("**Je m'appelle** is reflexive too: *I call myself*.")
            ], check: choose("Nous ___ couchons à onze heures.", ["nous", "se", "vous"], "With **nous**, the reflexive pronoun is also **nous**.")),
            Page("Negatives and infinitives", [
                .text("**Ne** comes before the reflexive pronoun, and **pas** after the verb."),
                .ex(["Je ne me lève pas tôt.|I don't get up early.", "Elle ne s'habille pas en noir.|She doesn't dress in black."]),
                .text("After another verb, the pronoun stays next to the infinitive and still matches the subject."),
                .ex(["Je veux me reposer.|I want to rest.", "Tu dois te coucher tôt.|You have to go to bed early."])
            ], check: build("He doesn't get up early.", "Il ne se lève pas tôt.", extra: ["le"])),
            Page("Putting your day in order", [
                .grid("French|English", ["d'abord|first", "puis|then", "ensuite|next", "après|after, afterwards", "enfin|finally", "avant|before", "pendant|during, for"]),
                .ex(["D'abord je me douche, puis je m'habille.|First I shower, then I get dressed.", "Ensuite, je prends le petit déjeuner.|Next, I have breakfast."]),
                .text("How often? Put these after the verb: **toujours** (*always*), **souvent** (*often*), **parfois** (*sometimes*), **rarement** (*rarely*). Put **tous les jours** (*every day*) at the end.")
            ], check: choose("Which word means *then*?", ["puis", "avant", "parfois"]))
        ],
        words: [w("se réveiller", "to wake up"), w("se lever", "to get up"), w("se laver", "to wash"), w("se doucher", "to have a shower"), w("se brosser les dents", "to brush one's teeth"), w("s'habiller", "to get dressed"), w("se reposer", "to rest"), w("se coucher", "to go to bed"), w("d'abord", "first"), w("puis", "then"), w("ensuite", "next, then"), w("enfin", "finally"), w("parfois", "sometimes"), w("tôt", "early"), w("tard", "late"), w("tous les jours", "every day")],
        reading: Reading("La journée de Camille", intro: "Camille is a nurse who starts early.", [
            "|Camille est infirmière. Elle se réveille à cinq heures et demie.|Camille is a nurse. She wakes up at half past five.",
            "|Elle se lève tout de suite, puis elle se douche et elle s'habille.|She gets up straight away, then she showers and gets dressed.",
            "|Elle prend un café, mais elle ne mange pas le matin.|She has a coffee, but she doesn't eat in the morning.",
            "|À six heures et quart, elle va à l'hôpital à vélo.|At a quarter past six, she goes to the hospital by bike.",
            "|Elle travaille jusqu'à quinze heures. Ensuite, elle se repose un peu.|She works until 3 p.m. Next, she rests a little.",
            "|Le soir, elle dîne avec son mari et ils se promènent parfois dans le parc.|In the evening, she has dinner with her husband and they sometimes go for a walk in the park.",
            "|Elle se couche tôt, vers vingt et une heures trente.|She goes to bed early, around half past nine."
        ], questions: [
            choose("À quelle heure est-ce que Camille se réveille ?", ["à 5 h 30", "à 6 h 15", "à 6 h 30"]),
            choose("Comment va-t-elle au travail ?", ["à vélo", "à pied", "en bus"]),
            choose("Que fait-elle après le travail ?", ["Elle se repose.", "Elle se couche.", "Elle prend un café."])
        ]),
        exercises: [
            fill("Je ___ lave les mains.", "me", en: "I wash my hands."),
            fill("Tu ___ habilles vite !", "t'", "**Te** becomes **t'** before a silent **h**.", en: "You get dressed quickly!"),
            fill("Elles se ___ à sept heures. (lever)", "lèvent", "The **e** becomes **è** before a silent ending.", en: "They get up at seven o'clock."),
            choose("Vous ___ couchez tard ?", ["vous", "se", "te"]),
            build("I want to rest.", "Je veux me reposer.", extra: ["se", "repose"]),
            say("I get up at seven o'clock.", "Je me lève à sept heures."),
            say("We go to bed late. (nous)", "Nous nous couchons tard."),
            hear("D'abord, il se douche.", "First, he has a shower.")
        ])

    static let home = Unit(
        15, "Chez moi", "Home, there is, this and that", icon: "house.fill",
        goals: ["Describe your home", "Use il y a and chez", "Use ce, cet, cette, ces"],
        pages: [
            Page("Il y a: there is, there are", [
                .text("One phrase covers both *there is* and *there are*. It never changes."),
                .ex(["Il y a une table dans la cuisine.|There is a table in the kitchen.", "Il y a trois chambres.|There are three bedrooms.", "Il n'y a pas de balcon.|There is no balcony.", "Est-ce qu'il y a un jardin ?|Is there a garden?"])
            ], check: choose("Il n'y a pas ___ garage.", ["de", "un", "le"], "**Un** becomes **de** after a negative.")),
            Page("Chez", [
                .text("**Chez** means *at the home of* or *at the business of* a person. It never takes **à**."),
                .ex(["Je suis chez moi.|I'm at home.", "On va chez Paul ?|Shall we go to Paul's?", "Elle est chez le dentiste.|She's at the dentist's."]),
                .text("After **chez** and other prepositions, use the strong pronouns."),
                .grid("Strong pronoun|English", ["moi|me", "toi|you", "lui|him", "elle|her", "nous|us", "vous|you", "eux|them", "elles|them (feminine)"]),
                .ex(["C'est pour toi.|It's for you.", "Je viens avec eux.|I'm coming with them."])
            ], check: choose("We're going to his place.", ["On va chez lui.", "On va chez il.", "On va à lui."], "After a preposition, *him* is **lui**.")),
            Page("This, that, these, those", [
                .text("French uses one set of words for *this* and *that*."),
                .grid("Use|Form|Example", ["masculine|ce|ce lit", "masculine + vowel or silent h|cet|cet appartement", "feminine|cette|cette chaise", "plural|ces|ces rideaux"], say: [2]),
                .text("To contrast two things, add **-ci** (*here*) or **-là** (*there*): **ce livre-ci, pas ce livre-là**.")
            ], check: choose("J'aime ___ appartement.", ["cet", "ce", "cette"], "**Appartement** is masculine and starts with a vowel.")),
            Page("Rooms and floors", [
                .ex(["J'habite dans un appartement, au troisième étage.|I live in a flat, on the third floor.", "La salle de bains est à côté de ma chambre.|The bathroom is next to my bedroom.", "Le loyer est de sept cents euros par mois.|The rent is seven hundred euros a month."]),
                .text("Ordinal numbers add **-ième**: **deuxième, troisième, quatrième**. Note the spelling of **cinquième** and **neuvième**. *First* is **premier / première**."),
                .warning("**Le rez-de-chaussée** is the ground floor. **Le premier étage** is one floor up, the second floor for Americans.")
            ], check: fill("cinq, le ___ étage", "cinquième", "**Cinq** gains a **u**: **cinquième**.", en: "five, the fifth floor"))
        ],
        words: [w("la cuisine", "kitchen, cooking"), w("la chambre", "bedroom"), w("le salon", "living room"), w("la salle de bains", "bathroom"), w("les toilettes", "toilet", .f), w("le jardin", "garden"), w("l'escalier", "staircase", .m), w("l'étage", "floor, storey", .m), w("le lit", "bed"), w("le canapé", "sofa"), w("l'armoire", "wardrobe", .f), w("la porte", "door"), w("le mur", "wall"), w("le loyer", "rent"), w("clair", "bright, light"), w("bruyant", "noisy")],
        reading: Reading("Appartement à louer", intro: "Read this advert for a flat to rent.", [
            "|À louer : bel appartement clair au centre de Bordeaux.|To let: beautiful bright flat in the centre of Bordeaux.",
            "|Cet appartement est au deuxième étage d'un vieil immeuble, sans ascenseur.|This flat is on the second floor of an old building, without a lift.",
            "|Il y a un grand salon, deux chambres et une petite cuisine équipée.|There is a large living room, two bedrooms and a small fitted kitchen.",
            "|La salle de bains est moderne. Les toilettes sont séparées.|The bathroom is modern. The toilet is separate.",
            "|Il n'y a pas de balcon, mais il y a un jardin commun derrière l'immeuble.|There is no balcony, but there is a shared garden behind the building.",
            "|Le quartier est calme, à cinq minutes à pied du tramway.|The neighbourhood is quiet, five minutes on foot from the tram.",
            "|Loyer : 850 euros par mois. Les animaux ne sont pas acceptés.|Rent: 850 euros a month. Pets are not accepted."
        ], questions: [
            choose("Combien de chambres y a-t-il ?", ["deux", "trois", "une"]),
            choose("What is missing from this building?", ["a lift", "a garden", "a kitchen"], "**Sans ascenseur** means *without a lift*."),
            choose("Can you bring your cat?", ["No", "Yes", "The advert doesn't say"], "**Les animaux ne sont pas acceptés.**")
        ]),
        exercises: [
            fill("___ maison est belle. (this)", "Cette", en: "This house is beautiful."),
            fill("Je n'aime pas ___ rideaux. (these)", "ces", "**Ces** (*these*) sounds like **ses** (*his, her*) but is spelled with **c**.", en: "I don't like these curtains."),
            choose("Tu viens avec ___ ?", ["moi", "je", "me"], "After **avec**, use a strong pronoun."),
            choose("Le lit est dans…", ["la chambre", "la cuisine", "le jardin"]),
            build("There is no lift in this building.", "Il n'y a pas d'ascenseur dans cet immeuble.", extra: ["ce", "un"]),
            say("There are two bedrooms.", "Il y a deux chambres."),
            say("I'm at home. (use chez)", "Je suis chez moi."),
            hear("Cet escalier est bruyant.", "This staircase is noisy.")
        ])

    static let otherVerbs = Unit(
        16, "Finir, vendre, partir", "The other verb families", icon: "arrow.triangle.branch",
        goals: ["Conjugate regular -ir and -re verbs", "Use partir, sortir and dormir", "Choose between savoir and connaître"],
        pages: [
            Page("Regular -ir verbs", [
                .text("Remove **-ir** and add these endings. Look out for **-iss-** in the plural."),
                .grid("|finir|Meaning", ["je|finis|I finish", "tu|finis|you finish", "il / elle / on|finit|he / she finishes", "nous|finissons|we finish", "vous|finissez|you finish", "ils / elles|finissent|they finish"], say: [0, 1]),
                .text("Same pattern: **choisir** (*choose*), **réussir** (*succeed*), **grandir** (*grow up*), **remplir** (*fill in*), **obéir** (*obey*).")
            ], check: fill("Nous ___ un dessert. (choisir)", "choisissons", "Plural forms have **-iss-**.", en: "We are choosing a dessert.")),
            Page("Regular -re verbs", [
                .text("Remove **-re**. With **il** and **elle** there is no ending at all."),
                .grid("|vendre|Meaning", ["je|vends|I sell", "tu|vends|you sell", "il / elle / on|vend|he / she sells", "nous|vendons|we sell", "vous|vendez|you sell", "ils / elles|vendent|they sell"], say: [0, 1]),
                .ex(["J'attends le bus.|I'm waiting for the bus.", "Il répond au téléphone.|He answers the phone.", "Tu entends la musique ?|Can you hear the music?"]),
                .warning("**Attendre** already includes *for*: **j'attends le bus**, never ~~j'attends pour le bus~~.")
            ], check: choose("Elle ___ sa voiture.", ["vend", "vends", "vendt"], "No ending with **elle**.")),
            Page("Partir, sortir, dormir", [
                .text("A small group of **-ir** verbs has its own pattern. They drop a consonant in the singular and never take **-iss-**."),
                .grid("|partir|sortir|dormir", ["je|pars|sors|dors", "tu|pars|sors|dors", "il / elle / on|part|sort|dort", "nous|partons|sortons|dormons", "vous|partez|sortez|dormez", "ils / elles|partent|sortent|dorment"], say: [0, 1]),
                .ex(["Je pars demain matin.|I'm leaving tomorrow morning.", "On sort ce soir ?|Shall we go out tonight?"])
            ], check: choose("Nous ___ à huit heures.", ["partons", "partissons", "parts"], "**Partir** has no **-iss-**.")),
            Page("Savoir or connaître?", [
                .text("Both mean *to know*. **Savoir** is for facts and skills. **Connaître** is for people, places and works you are familiar with."),
                .ex(["Je sais où il habite.|I know where he lives.", "Elle sait nager.|She can swim. (she knows how to)", "Tu connais Marseille ?|Do you know Marseille?", "Je connais bien ton frère.|I know your brother well."]),
                .tip("If you can follow *know* with *that*, *where* or *how to*, use **savoir**. If a noun follows for a person or place, use **connaître**.")
            ], check: choose("Vous ___ un bon restaurant ?", ["connaissez", "savez", "connaît"], "A place takes **connaître**."))
        ],
        words: [w("finir", "to finish"), w("choisir", "to choose"), w("réussir", "to succeed"), w("vendre", "to sell"), w("attendre", "to wait for"), w("répondre", "to answer"), w("entendre", "to hear"), w("perdre", "to lose"), w("partir", "to leave"), w("sortir", "to go out"), w("dormir", "to sleep"), w("savoir", "to know (a fact, how to)"), w("connaître", "to know (a person, a place)"), w("le travail", "work, job"), w("la réunion", "meeting"), w("déjà", "already")],
        reading: Reading("Vendredi soir au bureau", intro: "Two colleagues talk at the end of the week.", [
            "Julie|Tu finis à quelle heure ce soir ?|What time do you finish tonight?",
            "Marc|À six heures. J'attends une réponse d'un client.|At six. I'm waiting for an answer from a customer.",
            "Julie|Nous sortons avec Inès. Tu viens ?|We're going out with Inès. Are you coming?",
            "Marc|Avec plaisir ! Vous choisissez un restaurant ?|With pleasure! Are you choosing a restaurant?",
            "Julie|Oui. Tu connais Chez Lulu ? Ils vendent aussi des plats à emporter.|Yes. Do you know Chez Lulu? They also sell takeaway food.",
            "Marc|Je connais ce restaurant, mais je ne sais pas où il est.|I know that restaurant, but I don't know where it is.",
            "Julie|Près de la gare. Nous partons à sept heures !|Near the station. We're leaving at seven!"
        ], questions: [
            choose("Qu'est-ce que Marc attend ?", ["une réponse", "un bus", "Inès"]),
            choose("What does Marc not know?", ["where the restaurant is", "who Inès is", "when he finishes"]),
            choose("Why does Marc use both « connais » and « sais »?", ["He is familiar with the place but lacks a fact", "One is formal", "They mean exactly the same"])
        ]),
        exercises: [
            fill("Ils ___ leurs devoirs. (finir)", "finissent", en: "They are finishing their homework."),
            fill("J'___ mon ami. (attendre)", "attends", en: "I'm waiting for my friend."),
            fill("Elle ___ huit heures par nuit. (dormir)", "dort", en: "She sleeps eight hours a night."),
            choose("Tu ___ parler espagnol ?", ["sais", "connais", "peut"], "A skill takes **savoir**."),
            build("We are choosing a film.", "Nous choisissons un film.", extra: ["choisons", "une"]),
            say("I'm leaving tomorrow.", "Je pars demain."),
            say("He is selling his car.", "Il vend sa voiture."),
            hear("Vous attendez le train ?", "Are you waiting for the train?")
        ])

    static let weather = Unit(
        17, "Quel temps fait-il ?", "Weather, sports and faire", icon: "cloud.sun.fill",
        goals: ["Conjugate faire", "Talk about the weather", "Say which sports and music you play"],
        pages: [
            Page("Faire: to do, to make", [
                .grid("|faire|Meaning", ["je|fais|I do, I make", "tu|fais|you do", "il / elle / on|fait|he / she does", "nous|faisons|we do", "vous|faites|you do", "ils / elles|font|they do"], say: [0, 1]),
                .text("**Faire** appears in dozens of everyday phrases."),
                .ex(["faire la cuisine|to cook", "faire les courses|to do the food shopping", "faire la vaisselle|to do the dishes", "faire du vélo|to cycle", "faire attention|to be careful"]),
                .warning("Only three verbs end in **-tes** with **vous**: **vous êtes**, **vous faites**, **vous dites**. *Faisons* is pronounced *fuh-zon*.")
            ], check: fill("Qu'est-ce que vous ___ ? (faire)", "faites", "Not ~~faisez~~.", en: "What are you doing?")),
            Page("The weather", [
                .text("Weather uses **il fait** for how it feels, and special verbs for rain and snow."),
                .grid("French|English", ["Il fait beau.|The weather is nice.", "Il fait mauvais.|The weather is bad.", "Il fait chaud.|It's hot.", "Il fait froid.|It's cold.", "Il y a du soleil.|It's sunny.", "Il y a du vent.|It's windy.", "Il pleut.|It's raining.", "Il neige.|It's snowing.", "Il fait vingt degrés.|It's 20 degrees."]),
                .warning("A person who feels cold uses **avoir**: **j'ai froid**. The weather uses **faire**: **il fait froid**.")
            ], check: choose("You look outside: snow everywhere.", ["Il fait froid.", "Il est froid.", "Il a froid."], "**Il a froid** would mean *he is cold*.")),
            Page("Sports and instruments", [
                .text("**Faire de** works for any activity. **Jouer à** is for games and team sports. **Jouer de** is for musical instruments."),
                .grid("Pattern|Example|Meaning", ["faire de|Je fais de la natation.|I swim.", "faire de|Il fait du ski.|He skis.", "jouer à|Nous jouons au tennis.|We play tennis.", "jouer à|Ils jouent aux cartes.|They play cards.", "jouer de|Elle joue du piano.|She plays the piano.", "jouer de|Tu joues de la guitare ?|Do you play the guitar?"], say: [1])
            ], check: choose("Elle joue ___ violon.", ["du", "au", "le"], "Instruments take **jouer de**."))
        ],
        words: [w("faire", "to do, to make"), w("le temps", "weather, time"), w("le soleil", "sun"), w("la pluie", "rain"), w("la neige", "snow"), w("le vent", "wind"), w("le nuage", "cloud"), w("l'orage", "storm", .m), w("la natation", "swimming"), w("la randonnée", "hiking, hike"), w("le vélo", "bicycle, cycling"), w("une équipe", "a team"), w("les courses", "food shopping", .f), w("la vaisselle", "washing-up, dishes"), w("chaud", "hot"), w("froid", "cold")],
        reading: Reading("La météo du week-end", intro: "Listen to the forecast, then see what the family decides.", [
            "Radio|Samedi, il fait beau dans le sud, avec vingt-huit degrés à Nice.|On Saturday, the weather is nice in the south, with twenty-eight degrees in Nice.",
            "Radio|À Paris, il y a des nuages et il fait dix-huit degrés.|In Paris, it is cloudy and eighteen degrees.",
            "Radio|Dimanche, il pleut dans le nord et il y a des orages à l'ouest.|On Sunday, it is raining in the north and there are storms in the west.",
            "Papa|Qu'est-ce qu'on fait ce week-end, les enfants ?|What are we doing this weekend, children?",
            "Zoé|Samedi, on fait du vélo ! Il ne pleut pas.|On Saturday, let's go cycling! It's not raining.",
            "Papa|Bonne idée. Et dimanche ?|Good idea. And on Sunday?",
            "Zoé|Dimanche, on reste à la maison et on joue aux cartes. Et toi, tu fais la vaisselle !|On Sunday, we stay at home and play cards. And you do the dishes!"
        ], questions: [
            choose("Quel temps fait-il à Nice samedi ?", ["Il fait beau et chaud.", "Il pleut.", "Il y a des nuages."]),
            choose("Il fait combien à Paris ?", ["18 degrés", "28 degrés", "8 degrés"]),
            choose("Pourquoi restent-ils à la maison dimanche ?", ["parce qu'il pleut", "parce qu'il neige", "parce qu'ils sont fatigués"])
        ]),
        exercises: [
            fill("Nous ___ du ski en hiver. (faire)", "faisons", en: "We ski in winter."),
            fill("Ils ___ les courses. (faire)", "font", en: "They are doing the food shopping."),
            choose("Je joue ___ football.", ["au", "du", "le"], "Team sports take **jouer à**."),
            choose("Il ___ du vent.", ["y a", "fait", "est"], "**Il y a du vent.**"),
            build("I'm not cycling today.", "Je ne fais pas de vélo aujourd'hui.", extra: ["du"]),
            say("It's raining.", "Il pleut."),
            say("The weather is nice.", "Il fait beau.|Il fait beau temps."),
            hear("Il neige et il fait froid.", "It's snowing and it's cold.")
        ])

    static let travel = Unit(
        18, "Bon voyage !", "Countries, transport and commands", icon: "airplane",
        goals: ["Use en, au, aux and à with places", "Give instructions", "Buy a ticket and use the pronoun y"],
        pages: [
            Page("To and in: cities and countries", [
                .text("Countries have a gender. Most that end in **-e** are feminine. The gender decides which word you use for *to* or *in*, and *from*."),
                .grid("Place|To, in|From", ["city|à Paris|de Paris", "feminine country|en France|de France", "masculine, starts with a vowel|en Iran|d'Iran", "masculine country|au Japon|du Japon", "plural country|aux États-Unis|des États-Unis"], say: [1, 2]),
                .ex(["J'habite au Canada.|I live in Canada.", "Nous allons en Espagne.|We're going to Spain.", "Il vient du Maroc.|He comes from Morocco."]),
                .warning("Some countries ending in **-e** are masculine: **le Mexique**, **le Cambodge**. So: **au Mexique**.")
            ], check: choose("Elle travaille ___ Portugal.", ["au", "en", "à"], "**Le Portugal** is masculine.")),
            Page("Venir and getting around", [
                .grid("|venir|Meaning", ["je|viens|I come", "tu|viens|you come", "il / elle / on|vient|he / she comes", "nous|venons|we come", "vous|venez|you come", "ils / elles|viennent|they come"], say: [0, 1]),
                .text("Use **en** for transport you sit inside, and **à** when you are on foot or on top."),
                .ex(["en train, en avion, en voiture|by train, by plane, by car", "à pied, à vélo, à cheval|on foot, by bike, on horseback", "Je voudrais un aller-retour pour Nice.|I'd like a return ticket to Nice.", "un aller simple|a one-way ticket"])
            ], check: choose("Je vais au travail ___ métro.", ["en", "à", "sur"])),
            Page("Commands", [
                .text("For orders and advice, use the present tense without the subject. Verbs in **-er** lose the **-s** of **tu**."),
                .grid("To tu|To vous|Let's", ["Regarde !|Regardez !|Regardons !", "Attends !|Attendez !|Attendons !", "Va !|Allez !|Allons !", "Sois calme !|Soyez calmes !|Soyons calmes !"], say: [0, 1, 2]),
                .ex(["Ne parle pas si vite !|Don't speak so fast!", "Lève-toi !|Get up!", "Prenez le bus numéro 6.|Take the number 6 bus."])
            ], check: choose("Tell a friend: *Eat!*", ["Mange !", "Manges !", "Mangez !"], "An **-er** verb drops the **-s**.")),
            Page("Y: there", [
                .text("**Y** replaces **à, en, dans, chez** + a place. It goes just before the verb."),
                .ex(["Tu vas à la gare ? Oui, j'y vais.|Are you going to the station? Yes, I'm going there.", "Ils habitent en Italie ? Non, ils n'y habitent plus.|Do they live in Italy? No, they don't live there any more.", "Je veux y aller.|I want to go there."]),
                .tip("You already know it from **il y a** and **on y va**.")
            ], check: build("I go there every day.", "J'y vais tous les jours.", extra: ["Je", "là"]))
        ],
        words: [w("le voyage", "journey, trip"), w("le pays", "country"), w("le train", "train"), w("l'avion", "aeroplane", .m), w("le bateau", "boat"), w("le billet", "ticket"), w("le quai", "platform"), w("la valise", "suitcase"), w("le passeport", "passport"), w("un aller-retour", "a return ticket"), w("la France", "France"), w("l'Espagne", "Spain", .f), w("le Canada", "Canada"), w("les États-Unis", "the United States", .m), w("la mer", "sea"), w("à l'étranger", "abroad")],
        reading: Reading("Au guichet", intro: "A traveller buys a ticket at the station.", [
            "Voyageur|Bonjour. Je voudrais un billet pour Marseille, s'il vous plaît.|Hello. I'd like a ticket to Marseille, please.",
            "Employée|Un aller simple ou un aller-retour ?|One-way or return?",
            "Voyageur|Un aller-retour. J'y vais vendredi et je reviens dimanche.|A return. I'm going there on Friday and coming back on Sunday.",
            "Employée|Il y a un train à neuf heures sept. Ça vous convient ?|There's a train at seven minutes past nine. Does that suit you?",
            "Voyageur|Oui, parfait. Est-ce qu'il est direct ?|Yes, perfect. Is it direct?",
            "Employée|Non, changez à Lyon. Ça fait quatre-vingt-quinze euros.|No, change at Lyon. That's ninety-five euros.",
            "Voyageur|Voilà. Le train part de quel quai ?|Here you are. Which platform does the train leave from?",
            "Employée|Du quai numéro quatre. N'oubliez pas votre passeport ! Ah non, vous restez en France. Bon voyage !|From platform four. Don't forget your passport! Oh no, you're staying in France. Have a good trip!"
        ], questions: [
            choose("Quand est-ce que le voyageur revient ?", ["dimanche", "vendredi", "samedi"]),
            choose("Ça coûte combien ?", ["95 €", "85 €", "75 €"], "4 × 20 + 15 = 95."),
            choose("What must the traveller do in Lyon?", ["change trains", "buy another ticket", "show a passport"])
        ]),
        exercises: [
            fill("Ils habitent ___ États-Unis.", "aux", "Plural country: **aux**.", en: "They live in the United States."),
            fill("Je vais ___ Italie cet été.", "en", "**L'Italie** is feminine.", en: "I'm going to Italy this summer."),
            fill("Elle ___ du Brésil. (venir)", "vient", en: "She comes from Brazil."),
            choose("Tell a stranger: *Wait here!*", ["Attendez ici !", "Attends ici !", "Attendre ici !"]),
            build("Don't forget your passport! (vous)", "N'oubliez pas votre passeport !", extra: ["ton", "ne"]),
            say("I live in Canada.", "J'habite au Canada.|Je vis au Canada."),
            say("We're going there by train. (nous, use y)", "Nous y allons en train."),
            hear("Je voudrais un aller-retour.", "I would like a return ticket.")
        ])
}
