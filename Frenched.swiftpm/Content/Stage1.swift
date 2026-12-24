import Foundation

enum Stage1 {
    static let units: [Unit] = [greetings, sounds, introductions, nouns, having, erVerbs]

    static let greetings = Unit(
        1, "Bonjour !", "Greetings and politeness", icon: "hand.wave.fill",
        goals: ["Greet people and say goodbye", "Choose between tu and vous", "Ask how someone is"],
        pages: [
            Page("Saying hello and goodbye", [
                .text("French people greet each other before anything else, even in a shop. Use **bonjour** in the daytime and **bonsoir** from early evening. **Salut** is informal and means both *hi* and *bye*."),
                .ex(["Bonjour, madame.|Good morning, madam.", "Bonsoir, monsieur.|Good evening, sir.", "Salut, Léa !|Hi, Léa!", "Au revoir, à demain !|Goodbye, see you tomorrow!", "Bonne journée !|Have a good day!"]),
                .tip("**Bonne nuit** is only for bedtime. When you leave a restaurant in the evening, say **bonne soirée**.")
            ], check: choose("You enter a bakery at 10 a.m. What do you say?", ["Bonjour, madame.", "Bonne nuit, madame.", "Bonsoir, madame."], "**Bonjour** is the daytime greeting.")),
            Page("Tu or vous?", [
                .text("French has two words for *you*. The choice shows how close you are to the person."),
                .grid("Word|Use it with", ["tu|one friend, a relative, a child, a pet", "vous|a stranger, a shop assistant, your boss", "vous|two or more people, always"]),
                .ex(["Comment vas-tu ?|How are you? (to a friend)", "Comment allez-vous ?|How are you? (formal, or to several people)"]),
                .tip("Not sure? Use **vous**. The other person may say: **On peut se tutoyer** (*we can say tu to each other*).")
            ], check: choose("Which word do you use with two of your best friends together?", ["vous", "tu"], "Two people are always **vous**, however well you know them.")),
            Page("How are you?", [
                .text("The easiest question is **Ça va ?** It works as the question *and* the answer."),
                .ex(["Ça va ?|How are you?", "Ça va bien, merci. Et toi ?|I'm fine, thanks. And you? (informal)", "Très bien, merci. Et vous ?|Very well, thank you. And you? (formal)", "Comme ci, comme ça.|So-so.", "Pas mal.|Not bad."]),
                .text("Being polite matters. *Please* also has two forms: **s'il te plaît** (tu) and **s'il vous plaît** (vous)."),
                .warning("Notice the space before **?** and **!** in French. It is part of correct spelling.")
            ], check: choose("A stranger asks: « Comment allez-vous ? » You reply:", ["Très bien, merci. Et vous ?", "Très bien, merci. Et toi ?"], "Answer **vous** with **vous**."))
        ],
        words: [w("bonjour", "hello, good morning"), w("bonsoir", "good evening"), w("salut", "hi, bye (informal)"), w("au revoir", "goodbye"), w("à demain", "see you tomorrow"), w("à bientôt", "see you soon"), w("merci", "thank you"), w("s'il vous plaît", "please (formal)"), w("s'il te plaît", "please (informal)"), w("de rien", "you're welcome"), w("pardon", "sorry, excuse me"), w("oui", "yes"), w("non", "no"), w("bien", "well"), w("un ami", "a friend (male)"), w("une amie", "a friend (female)")],
        reading: Reading("Dans la rue", intro: "Two pairs of people meet in the street. Who says tu and who says vous?", [
            "Léa|Salut, Hugo ! Ça va ?|Hi, Hugo! How are you?",
            "Hugo|Ça va bien, merci. Et toi ?|I'm fine, thanks. And you?",
            "Léa|Pas mal. À demain !|Not bad. See you tomorrow!",
            "M. Martin|Bonjour, madame Petit. Comment allez-vous ?|Good morning, Mrs Petit. How are you?",
            "Mme Petit|Très bien, merci. Et vous, monsieur Martin ?|Very well, thank you. And you, Mr Martin?",
            "M. Martin|Très bien aussi, merci. Bonne journée, madame !|Very well too, thank you. Have a good day, madam!",
            "Mme Petit|Merci, au revoir !|Thank you, goodbye!"
        ], questions: [
            choose("Léa et Hugo sont…", ["des amis", "monsieur et madame", "des collègues qui se vouvoient"], "They say **salut** and **toi**, so they are friends."),
            choose("How is Léa?", ["Not bad", "Very well", "Ill"], "She says **pas mal**."),
            choose("How does Mr Martin say goodbye?", ["Bonne journée", "Bonne nuit", "À demain"])
        ]),
        exercises: [
            choose("How do you say *thank you*?", ["merci", "pardon", "de rien"]),
            fill("Comment allez-___ ?", "vous", "Formal *how are you?*", en: "How are you? (formal)"),
            fill("Ça va bien. Et ___ ?", "toi", "After **et**, *you* is **toi** (informal) or **vous** (formal).", en: "I'm fine. And you? (to a friend)"),
            build("See you tomorrow, Léa!", "À demain, Léa !", extra: ["bonjour"]),
            say("Good evening, sir.", "Bonsoir, monsieur.|Bonsoir monsieur"),
            choose("Somebody says « Merci ! » You answer:", ["De rien.", "S'il vous plaît.", "Bonjour."]),
            hear("Très bien, merci.", "Very well, thank you."),
            say("Please (to a shop assistant)", "s'il vous plaît")
        ])

    static let sounds = Unit(
        2, "Les sons et les accents", "Alphabet, accents and sounds", icon: "character.book.closed.fill",
        goals: ["Say the alphabet and spell your name", "Recognise the five accent marks", "Predict how a written word sounds"],
        pages: [
            Page("The alphabet", [
                .text("French uses the same 26 letters as English, with different names. Tap a row to hear it. Watch **e**, **g**, **i** and **j**: they are easy to mix up."),
                .grid("Letters|Sounds like", ["a, b, c, d|ah, bay, say, day", "e, f, g, h|uh, eff, zhay, ash", "i, j, k, l|ee, zhee, kah, ell", "m, n, o, p|emm, enn, oh, pay", "q, r, s, t|kü, air, ess, tay", "u, v, w|ü, vay, doo-bluh-vay", "x, y, z|eeks, ee-grek, zed"]),
                .ex(["Comment ça s'écrit ?|How is that spelled?", "Ça s'écrit P, A, U, L.|It's spelled P, A, U, L."]),
                .tip("For a double letter say **deux**: *Anna* is **A, deux N, A**.")
            ], check: choose("Which French letter is pronounced *zhee*?", ["j", "g", "i"], "**J** is *zhee*, **G** is *zhay*, and **I** is *ee*.", audio: "j")),
            Page("The accents", [
                .text("Accents are part of the spelling. Some change the sound, others separate two words that look the same."),
                .grid("Mark|Name|Example", ["é|accent aigu|le café", "è, à, ù|accent grave|le père, là, où", "ê, â, î, ô, û|accent circonflexe|la fête, l'hôtel", "ë, ï|tréma|Noël, le maïs", "ç|cédille|ça, le garçon"], say: [2]),
                .text("**é** is a closed sound, close to *ay*. **è** and **ê** are open, like the *e* in *bet*. **ç** makes a soft *s* sound before a, o and u."),
                .warning("Small words change meaning with an accent: **a** (has) and **à** (to, at); **ou** (or) and **où** (where); **la** (the) and **là** (there).")
            ], check: choose("Which word means *where*?", ["où", "ou"], "**Où** with an accent is *where*. **Ou** is *or*.")),
            Page("Letter teams", [
                .text("Groups of letters always make the same sound. Learn these and you can read almost any word aloud."),
                .grid("Spelling|Sound|Example", ["ou|oo|vous", "u|ü, say *ee* with round lips|tu", "oi|wa|trois", "au, eau|oh|l'eau", "eu, œu|uh, with round lips|deux", "ai, ei|e as in *bet*|la maison", "ch|sh|le chat", "gn|ny as in *canyon*|la montagne", "qu|k|quatre", "ille|ee-y|la famille"], say: [2])
            ], check: choose("How is **oi** pronounced in *trois*?", ["wa", "oy", "ee"], "**Oi** is always *wa*: trois, moi, au revoir.", audio: "trois")),
            Page("Nasal vowels and silent letters", [
                .text("When a vowel is followed by **n** or **m** in the same syllable, the air goes through your nose and the *n* itself is not pronounced."),
                .grid("Spelling|Example|Meaning", ["an, en, am, em|un enfant|a child", "on, om|bonjour|hello", "in, ain, ein, im|le pain|bread", "un, um|lundi|Monday"], say: [1]),
                .text("Most final consonants are silent: **petit**, **vous**, **trop**. The final letters **c, r, f, l** (think of the word *careful*) are often pronounced: **avec, bonjour, neuf, avril**. The **-r** of **-er** verbs stays silent: **parler**."),
                .text("A silent final consonant often wakes up before a vowel. This is called **liaison**: *vous* is *voo*, but **vous‿avez** is *voo-zavay*."),
                .ex(["les amis|the friends (you hear a z)", "un petit enfant|a small child (you hear a t)"]),
                .tip("**H** is never pronounced: **l'hôtel** starts with an *o* sound.")
            ], check: choose("Which final letter do you hear?", ["avec", "petit", "vous"], "**C** is one of the *careful* letters.", audio: "avec"))
        ],
        words: [w("le café", "coffee, café"), w("la fête", "party"), w("le père", "father"), w("le garçon", "boy"), w("l'hôtel", "hotel", .m), w("Noël", "Christmas"), w("où", "where"), w("ou", "or"), w("là", "there"), w("l'eau", "water", .f), w("le chat", "cat"), w("la montagne", "mountain"), w("la maison", "house"), w("la famille", "family"), w("un enfant", "a child"), w("la sœur", "sister", note: "The letters o and e are joined: œ.")],
        reading: Reading("À l'hôtel", intro: "A guest spells their name at the reception desk.", [
            "Réceptionniste|Bonsoir ! Votre nom, s'il vous plaît ?|Good evening! Your name, please?",
            "Client|Bonsoir. Lefèvre.|Good evening. Lefèvre.",
            "Réceptionniste|Comment ça s'écrit ?|How is it spelled?",
            "Client|L, E, F, E accent grave, V, R, E.|L, E, F, E grave, V, R, E.",
            "Réceptionniste|Et votre prénom ?|And your first name?",
            "Client|François, avec une cédille.|François, with a cedilla.",
            "Réceptionniste|Merci. Voilà, chambre trois. Bonne nuit !|Thank you. Here you are, room three. Good night!"
        ], questions: [
            choose("Which name has an accent grave?", ["Lefèvre", "François"], "**è** in *Lefèvre* carries the accent grave."),
            choose("What does « votre prénom » mean?", ["your first name", "your surname", "your address"], "**Le nom** is the surname, **le prénom** the first name."),
            choose("Which room is it?", ["room 3", "room 2", "room 10"])
        ]),
        exercises: [
            choose("What is the mark on **ç** called?", ["cédille", "tréma", "accent aigu"]),
            fill("Tu habites ___ ?", "où", "*Where* is **où**, with an accent.", en: "Where do you live?", strict: true),
            fill("Un thé ___ un café ?", "ou", "*Or* is **ou**, without an accent.", en: "A tea or a coffee?", strict: true),
            choose("Which word rhymes with *l'eau*?", ["au", "ou", "oui"], "**Eau**, **au** and **o** all sound like *oh*.", audio: "l'eau"),
            hear("le garçon", "the boy", "Without the cedilla, **c** before **o** would sound like *k*."),
            choose("In which word do you hear a nasal vowel?", ["bon", "bonne", "beau"], "In **bonne** the double *n* starts a new syllable, so the vowel is not nasal.", audio: "bon"),
            hear("la fête", "the party"),
            choose("Which team makes the sound *sh*?", ["ch", "gn", "qu"], audio: "le chat")
        ])

    static let introductions = Unit(
        3, "Je me présente", "Introducing yourself with être", icon: "person.fill",
        goals: ["Use the subject pronouns", "Conjugate être", "Say your name, nationality and job"],
        pages: [
            Page("Who is doing it? Subject pronouns", [
                .grid("Pronoun|Meaning", ["je|I", "tu|you (one person, informal)", "il|he, it (masculine)", "elle|she, it (feminine)", "on|we (everyday speech), people", "nous|we", "vous|you (formal or plural)", "ils|they (masculine or mixed)", "elles|they (all feminine)"]),
                .tip("In conversation, **on** is used far more than **nous**. It takes the same verb form as **il** and **elle**."),
                .warning("One man among a hundred women is enough: the group is **ils**.")
            ], check: choose("Which pronoun replaces « Marie et Paul »?", ["ils", "elles", "vous"], "A mixed group takes **ils**.")),
            Page("Être: to be", [
                .text("**Être** is the most important verb in French. It is irregular, so learn it by heart."),
                .grid("|être|Meaning", ["je|suis|I am", "tu|es|you are", "il / elle / on|est|he / she / it is, we are", "nous|sommes|we are", "vous|êtes|you are", "ils / elles|sont|they are"], say: [0, 1]),
                .ex(["Je suis Camille.|I am Camille.", "Nous sommes à Paris.|We are in Paris.", "Vous êtes madame Petit ?|Are you Mrs Petit?"])
            ], check: fill("Nous ___ à Paris. (être)", "sommes", "**Nous sommes** is the only form that ends in **-mes**.", en: "We are in Paris.")),
            Page("Nationality and job", [
                .text("A nationality agrees with the person. Usually, add **-e** for a woman. The final consonant, silent before, is now pronounced."),
                .grid("Man|Woman|Meaning", ["français|française|French", "anglais|anglaise|English", "américain|américaine|American", "canadien|canadienne|Canadian", "belge|belge|Belgian"], say: [0, 1]),
                .ex(["Elle est française.|She is French.", "Je suis étudiant.|I am a student. (man)", "Je suis étudiante.|I am a student. (woman)"]),
                .warning("Leave out *a* with jobs: **Il est professeur**, not ~~Il est un professeur~~. Nationalities take a small letter as adjectives: **Il est français**.")
            ], check: choose("Emma ___ américaine.", ["est", "es", "et"], "**Est** means *is*. **Et** means *and*.")),
            Page("My name is…", [
                .ex(["Je m'appelle Karim.|My name is Karim.", "Comment tu t'appelles ?|What's your name? (informal)", "Comment vous appelez-vous ?|What's your name? (formal)", "Il s'appelle Paul.|His name is Paul.", "Enchanté ! / Enchantée !|Pleased to meet you! (man / woman)"]),
                .text("**Je m'appelle** literally means *I call myself*. Note the double **l**. To say where you are from, use **je viens de** + city, or simply **je suis de** + city.")
            ], check: fill("Je m'___ Julie.", "appelle", "Two **p**s and two **l**s: **appelle**.", en: "My name is Julie."))
        ],
        words: [w("je m'appelle", "my name is"), w("enchanté", "pleased to meet you (said by a man)"), w("le nom", "surname, name"), w("le prénom", "first name"), w("français", "French"), w("anglais", "English"), w("américain", "American"), w("canadien", "Canadian"), w("un étudiant", "a student (male)"), w("une étudiante", "a student (female)"), w("un professeur", "a teacher"), w("un médecin", "a doctor"), w("un homme", "a man"), w("une femme", "a woman"), w("et", "and"), w("aussi", "also, too")],
        reading: Reading("Le premier cours", intro: "It is the first day of a language class.", [
            "Professeur|Bonjour ! Je m'appelle Claire Dubois. Je suis professeur de français.|Hello! My name is Claire Dubois. I am a French teacher.",
            "Emma|Bonjour, madame. Je m'appelle Emma. Je suis américaine.|Hello, madam. My name is Emma. I am American.",
            "Professeur|Enchantée, Emma. Vous êtes étudiante ?|Pleased to meet you, Emma. Are you a student?",
            "Emma|Oui, je suis étudiante. Et voici Marco. Il est italien.|Yes, I am a student. And this is Marco. He is Italian.",
            "Marco|Enchanté ! Je suis de Rome. Je suis médecin.|Pleased to meet you! I am from Rome. I am a doctor.",
            "Professeur|Vous êtes amis ?|Are you friends?",
            "Emma|Oui, nous sommes amis.|Yes, we are friends."
        ], questions: [
            choose("Quelle est la nationalité d'Emma ?", ["américaine", "italienne", "française"]),
            choose("Marco est…", ["médecin", "étudiant", "professeur"]),
            choose("Why is it « Enchantée » the first time and « Enchanté » the second?", ["The first speaker is a woman, the second a man", "The first is formal", "It is a spelling mistake"], "The ending agrees with the speaker.")
        ]),
        exercises: [
            fill("Je ___ étudiant. (être)", "suis", en: "I am a student."),
            fill("Vous ___ médecin ? (être)", "êtes", "**Êtes** has a circumflex.", en: "Are you a doctor?"),
            Exercise(id: "", kind: .match([Pair(fr: "je", en: "suis"), Pair(fr: "tu", en: "es"), Pair(fr: "nous", en: "sommes"), Pair(fr: "vous", en: "êtes"), Pair(fr: "ils", en: "sont")]), why: ""),
            choose("Elle est ___.", ["anglaise", "anglais", "une anglais"], "Add **-e** for a woman."),
            build("They are French. (women)", "Elles sont françaises.", extra: ["Ils", "français"]),
            say("She is a teacher.", "Elle est professeur.|Elle est professeure.|Elle est prof.", "No article before a job. **Professeure** is the modern feminine spelling."),
            say("My name is Paul.", "Je m'appelle Paul."),
            hear("Nous sommes amis.", "We are friends.")
        ])

    static let nouns = Unit(
        4, "Un, une, des", "Nouns, gender and articles", icon: "cube.fill",
        goals: ["Tell masculine and feminine nouns apart", "Use un, une, des, le, la, l', les", "Spell plurals correctly"],
        pages: [
            Page("Every noun has a gender", [
                .text("In French, all nouns are **masculine** or **feminine**, including things. A table is feminine and a book is masculine. It is a feature of the word, not of the object. Always learn a noun together with its article."),
                .grid("|Masculine|Feminine|Plural", ["a / some|un livre|une table|des livres", "the|le livre|la table|les livres"], say: [1, 2, 3]),
                .text("Before a vowel or a silent **h**, both **le** and **la** become **l'**."),
                .ex(["l'ami|the friend", "l'école|the school (feminine)", "l'homme|the man"])
            ], check: choose("___ école est grande.", ["L'", "La", "Le"], "**École** starts with a vowel, so **la** becomes **l'**.")),
            Page("Clues in the ending", [
                .text("The end of a word often gives its gender away. These patterns are right most of the time."),
                .grid("Usually masculine|Usually feminine", ["-age: le fromage|-tion: la question", "-ment: l'appartement|-té: la liberté", "-eau: le bureau|-ette: la baguette", "-isme: le tourisme|-ie: la boulangerie", "-oir: le miroir|-ure: la voiture"], say: [0, 1]),
                .warning("Some exceptions are very common: **l'eau** and **la page** are feminine, and **le musée** is masculine.")
            ], check: choose("Guess the gender of *nation*.", ["la nation", "le nation"], "Words ending in **-tion** are feminine.")),
            Page("Making plurals", [
                .text("Add **-s**. It is silent, so the article tells your ear that the word is plural."),
                .grid("Rule|One|Several", ["add -s|le livre|les livres", "-s, -x, -z: no change|le prix|les prix", "-eau, -eu: add -x|le gâteau|les gâteaux", "-al becomes -aux|l'animal|les animaux", "irregular|l'œil|les yeux"], say: [1, 2]),
                .tip("English drops *some*, French does not: *I have friends* is **J'ai des amis**.")
            ], check: fill("un journal, des ___", "journaux", "**-al** becomes **-aux**.", en: "a newspaper, some newspapers")),
            Page("What is it?", [
                .text("To name something, use **c'est** (*it is*) or **ce sont** (*they are*)."),
                .ex(["Qu'est-ce que c'est ?|What is it?", "C'est un stylo.|It's a pen.", "Ce sont des clés.|They are keys.", "Voilà le sac de Marie.|Here is Marie's bag."]),
                .text("French shows possession with **de**: *Marie's bag* is **le sac de Marie**, *the bag of Marie*. There is no apostrophe + s.")
            ], check: choose("___ des chaises.", ["Ce sont", "C'est", "Il est"], "Use **ce sont** before a plural noun."))
        ],
        words: [w("le livre", "book"), w("la table", "table"), w("la chaise", "chair"), w("le stylo", "pen"), w("le cahier", "notebook"), w("le sac", "bag"), w("la clé", "key"), w("le téléphone", "telephone"), w("l'ordinateur", "computer", .m), w("la voiture", "car"), w("l'école", "school", .f), w("le bureau", "desk, office"), w("l'arbre", "tree", .m), w("le gâteau", "cake"), w("le journal", "newspaper"), w("la fenêtre", "window")],
        reading: Reading("Le sac de Léa", intro: "Hugo is curious about what is in Léa's bag.", [
            "Hugo|Qu'est-ce que c'est, Léa ?|What is it, Léa?",
            "Léa|C'est un sac. C'est le sac de Marie.|It's a bag. It's Marie's bag.",
            "Hugo|Et dans le sac ?|And in the bag?",
            "Léa|Voilà un livre, des stylos et une clé.|Here is a book, some pens and a key.",
            "Hugo|C'est la clé de la voiture ?|Is it the car key?",
            "Léa|Non, c'est la clé de l'appartement. Et voilà des gâteaux !|No, it's the key to the flat. And here are some cakes!",
            "Hugo|Ah, les gâteaux ! Merci, Marie !|Ah, the cakes! Thank you, Marie!"
        ], questions: [
            choose("C'est le sac de…", ["Marie", "Léa", "Hugo"]),
            choose("What does the key open?", ["the flat", "the car", "the office"]),
            choose("Why « les gâteaux » in the last line, not « des »?", ["Hugo means the cakes just mentioned", "Because cakes are feminine", "Because there is only one"], "Use the definite article when both people know which ones.")
        ]),
        exercises: [
            choose("C'est ___ voiture.", ["une", "un", "des"], "Words in **-ure** are usually feminine."),
            choose("Voilà ___ ordinateur de Paul.", ["l'", "le", "la"], "**Ordinateur** starts with a vowel."),
            fill("un gâteau, trois ___", "gâteaux", "**-eau** takes **-x** in the plural.", en: "one cake, three cakes"),
            fill("un animal, des ___", "animaux", en: "an animal, some animals"),
            build("It is Marie's notebook.", "C'est le cahier de Marie.", extra: ["la", "des"]),
            say("They are keys.", "Ce sont des clés.|Ce sont des clefs.|C'est des clés."),
            say("What is it?", "Qu'est-ce que c'est ?"),
            hear("les fenêtres", "the windows")
        ])

    static let having = Unit(
        5, "Avoir et les nombres", "To have, age and numbers to 69", icon: "number",
        goals: ["Conjugate avoir", "Count to 69 and say your age", "Say you are hungry, cold or tired"],
        pages: [
            Page("Avoir: to have", [
                .grid("|avoir|Meaning", ["j'|ai|I have", "tu|as|you have", "il / elle / on|a|he / she has, we have", "nous|avons|we have", "vous|avez|you have", "ils / elles|ont|they have"], say: [0, 1]),
                .ex(["J'ai un chat.|I have a cat.", "Tu as une voiture ?|Do you have a car?", "Ils ont deux enfants.|They have two children."]),
                .warning("Listen carefully: **ils ont** has a *z* sound (*they have*), **ils sont** has an *s* sound (*they are*).")
            ], check: choose("Ils ___ un chien.", ["ont", "sont", "a"], "**Ont** is *have*, **sont** is *are*.")),
            Page("Numbers 0 to 69", [
                .grid("Number|French", ["0–4|zéro, un, deux, trois, quatre", "5–9|cinq, six, sept, huit, neuf", "10–13|dix, onze, douze, treize", "14–16|quatorze, quinze, seize", "17–19|dix-sept, dix-huit, dix-neuf", "20, 30, 40|vingt, trente, quarante", "50, 60|cinquante, soixante"], say: [1]),
                .text("Join tens and units with a hyphen: **vingt-deux**, **quarante-six**. With *one*, use **et**: **vingt et un**, **trente et un**."),
                .tip("Many texts now write hyphens everywhere: **vingt-et-un**. Both spellings are correct.")
            ], check: fill("41 = quarante ___", "et un", "21, 31, 41, 51 and 61 use **et un**.", en: "forty-one")),
            Page("Age and feelings with avoir", [
                .text("English *is* twenty years old. French *has* twenty years. Several everyday feelings work the same way."),
                .ex(["Quel âge as-tu ?|How old are you?", "J'ai vingt ans.|I am twenty.", "J'ai faim.|I am hungry.", "Tu as soif ?|Are you thirsty?", "Elle a froid.|She is cold.", "Nous avons chaud.|We are hot.", "Il a peur.|He is afraid.", "Vous avez raison.|You are right.", "J'ai besoin d'un stylo.|I need a pen."]),
                .warning("Never drop **ans**: *I am twenty* is **J'ai vingt ans**, not ~~Je suis vingt~~.")
            ], check: choose("How do you say *I am hungry*?", ["J'ai faim.", "Je suis faim.", "J'ai soif."], "French *has* hunger."))
        ],
        words: [w("un an", "a year"), w("l'âge", "age", .m), w("la faim", "hunger"), w("la soif", "thirst"), w("avoir froid", "to be cold"), w("avoir chaud", "to be hot"), w("avoir peur", "to be afraid"), w("avoir sommeil", "to be sleepy"), w("avoir raison", "to be right"), w("avoir besoin de", "to need"), w("le chien", "dog"), w("l'argent", "money", .m), w("le problème", "problem"), w("l'idée", "idea", .f), w("combien", "how much, how many"), w("beaucoup", "a lot")],
        reading: Reading("L'anniversaire de Nadia", intro: "It is Nadia's birthday, and her little brother wants cake.", [
            "Tom|Bon anniversaire, Nadia ! Tu as quel âge ?|Happy birthday, Nadia! How old are you?",
            "Nadia|J'ai vingt-six ans. Et toi, Sami, tu as quel âge ?|I'm twenty-six. And you, Sami, how old are you?",
            "Sami|J'ai huit ans. Et j'ai faim !|I'm eight. And I'm hungry!",
            "Nadia|Tu as raison. Nous avons un gâteau.|You're right. We have a cake.",
            "Tom|J'ai une idée : un gâteau et un café.|I have an idea: a cake and a coffee.",
            "Sami|Moi, j'ai soif. Vous avez de l'eau ?|I'm thirsty. Do you have any water?"
        ], questions: [
            choose("Quel âge a Nadia ?", ["26 ans", "16 ans", "36 ans"]),
            choose("Qui a faim ?", ["Sami", "Tom", "Nadia"], "He says **j'ai faim**."),
            fill("Sami a ___ ans.", "huit|8", en: "Sami is eight years old.")
        ]),
        exercises: [
            fill("Nous ___ une idée. (avoir)", "avons", en: "We have an idea."),
            fill("Elle ___ trente ans. (avoir)", "a", "Age uses **avoir**. The verb **a** has no accent.", en: "She is thirty.", strict: true),
            choose("How do you write 57?", ["cinquante-sept", "cinquante et sept", "soixante-sept"]),
            fill("vingt, trente, ___, cinquante", "quarante", en: "20, 30, 40, 50"),
            build("Do you have a problem? (formal)", "Vous avez un problème ?", extra: ["êtes", "une"]),
            say("I am twenty-one.", "J'ai vingt et un ans.|J'ai vingt-et-un ans.|J'ai 21 ans."),
            say("I am cold.", "J'ai froid."),
            hear("Ils ont deux chiens.", "They have two dogs.")
        ])

    static let erVerbs = Unit(
        6, "J'aime…", "Regular -er verbs and hobbies", icon: "gamecontroller.fill",
        goals: ["Conjugate any regular -er verb", "Talk about what you like", "Handle j' and small spelling changes"],
        pages: [
            Page("The -er pattern", [
                .text("About nine French verbs in ten end in **-er**, and nearly all follow one pattern. Remove **-er** and add these endings."),
                .grid("|parler|Meaning", ["je|parle|I speak, I am speaking", "tu|parles|you speak", "il / elle / on|parle|he / she speaks, we speak", "nous|parlons|we speak", "vous|parlez|you speak", "ils / elles|parlent|they speak"], say: [0, 1]),
                .warning("**-e**, **-es** and **-ent** are all silent. *Parle*, *parles* and *parlent* sound identical, so you must know the spelling."),
                .tip("French has one present tense. **Je parle** covers both *I speak* and *I am speaking*. Never add **être**.")
            ], check: fill("Ils ___ français. (parler)", "parlent", "**Ils** takes the silent ending **-ent**.", en: "They speak French.")),
            Page("Likes and dislikes", [
                .text("After **aimer**, **adorer** and **détester**, use **le, la, les** for things in general, or an infinitive for activities."),
                .ex(["J'adore le chocolat.|I love chocolate.", "J'aime bien la musique.|I quite like music.", "Elle déteste le sport.|She hates sport.", "Nous aimons danser.|We like dancing.", "Tu préfères le thé ou le café ?|Do you prefer tea or coffee?"]),
                .tip("With people, **j'aime** means *I love*. To say you simply like someone, use **j'aime bien**.")
            ], check: choose("J'aime ___ musique.", ["la", "une", "de la"], "For likes in general, use the definite article.")),
            Page("Elision: je becomes j'", [
                .text("Short words ending in **-e** lose it before a vowel or silent **h**: **je, me, te, se, le, ne, de, que**."),
                .ex(["j'aime|I like", "j'habite à Lyon|I live in Lyon", "j'écoute|I listen"]),
                .warning("**Tu** and **elle** never shorten: **tu aimes**, **elle aime**.")
            ], check: choose("___ habite à Paris.", ["J'", "Je", "Tu"], "The **h** is silent, so **je** becomes **j'**.")),
            Page("Small spelling changes", [
                .text("Some verbs change one letter to keep their sound regular."),
                .grid("Verb|je|nous|Why", ["manger|mange|mangeons|keeps g soft", "commencer|commence|commençons|keeps c soft", "acheter|achète|achetons|open e before a silent ending", "préférer|préfère|préférons|é becomes è", "s'appeler|m'appelle|nous appelons|doubles the l"], say: [1, 2])
            ], check: fill("Nous ___ une pizza. (manger)", "mangeons", "Without the **e**, **g** before **o** would be a hard sound.", en: "We are eating a pizza."))
        ],
        words: [w("parler", "to speak"), w("aimer", "to like, to love"), w("habiter", "to live (somewhere)"), w("travailler", "to work"), w("écouter", "to listen to"), w("regarder", "to watch, to look at"), w("jouer", "to play"), w("manger", "to eat"), w("danser", "to dance"), w("chanter", "to sing"), w("la musique", "music"), w("le film", "film"), w("les vacances", "holidays", .f, note: "Always plural in French."), w("la langue", "language, tongue"), w("souvent", "often"), w("toujours", "always, still")],
        reading: Reading("Le week-end de Karim", intro: "Karim describes a typical weekend.", [
            "|Je m'appelle Karim et j'habite à Lyon.|My name is Karim and I live in Lyon.",
            "|Je travaille beaucoup, mais j'adore le week-end.|I work a lot, but I love the weekend.",
            "|Le samedi, je joue au football avec des amis.|On Saturdays, I play football with some friends.",
            "|Le soir, nous mangeons une pizza et nous regardons un film.|In the evening, we eat a pizza and watch a film.",
            "|Le dimanche, j'écoute de la musique et je cuisine.|On Sundays, I listen to music and I cook.",
            "|Ma sœur chante très bien. Elle aime aussi danser.|My sister sings very well. She also likes dancing.",
            "|Et vous, vous aimez le week-end ?|And you, do you like the weekend?"
        ], questions: [
            choose("Où habite Karim ?", ["à Lyon", "à Paris", "à Rome"]),
            choose("Que fait Karim le samedi ?", ["Il joue au football.", "Il cuisine.", "Il travaille."]),
            choose("Qui aime danser ?", ["sa sœur", "Karim", "ses amis"])
        ]),
        exercises: [
            fill("Tu ___ à Paris ? (habiter)", "habites", "**Tu** always takes **-s** here.", en: "Do you live in Paris?"),
            fill("Vous ___ la radio ? (écouter)", "écoutez", en: "Are you listening to the radio?"),
            fill("Nous ___ à neuf heures. (commencer)", "commençons", "**Ç** keeps the soft *s* sound before **o**.", en: "We start at nine o'clock.", strict: true),
            choose("Mes amis ___ un film.", ["regardent", "regarde", "regardes"], "**Mes amis** = **ils**."),
            build("I love chocolate and music.", "J'adore le chocolat et la musique.|J'adore la musique et le chocolat.", extra: ["un"]),
            say("We like dancing.", "Nous aimons danser.|On aime danser.", "After **aimer**, use an infinitive."),
            say("She works a lot.", "Elle travaille beaucoup."),
            hear("J'habite à Lyon.", "I live in Lyon.")
        ])
}
