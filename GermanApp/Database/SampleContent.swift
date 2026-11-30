//
//  SampleContent.swift
//  GermanApp
//
//  Expanded authentic B1–B2 German curriculum:
//  - 6 Reading Passages (Articles, Dialogues, Everyday Stories across B1 & B2)
//  - 28 Core Vocabulary Items (plus 5 in german_curriculum_seed.json = 33 seeded into SQLite)
//  - 5 Listening Tracks (Announcements, Conversations, Radio/Everyday Clips across B1 & B2)
//  - 4 Quiz Decks (including Weekly Progress Test)
//

import Foundation

enum SampleContent {

    // MARK: - Word Normalization Helper

    static func normalizeToken(_ token: String) -> String {
        token
            .trimmingCharacters(in: CharacterSet.punctuationCharacters.union(.whitespacesAndNewlines))
            .replacingOccurrences(of: "„", with: "")
            .replacingOccurrences(of: "“", with: "")
            .replacingOccurrences(of: "”", with: "")
            .replacingOccurrences(of: "‚", with: "")
            .replacingOccurrences(of: "‘", with: "")
            .lowercased()
    }

    // MARK: - 1. Reading Passages (6 Complete B1 & B2 Articles, Dialogues, and Everyday Stories)

    static let readingPassages: [ReadingPassage] = [
        // Passage 1: B1 Article
        ReadingPassage(
            id: "read-b1-four-day-week",
            titleGerman: "Die Vier-Tage-Woche im Handwerk",
            titleEnglish: "The Four-Day Workweek in Skilled Trades",
            level: .b1,
            format: .article,
            topic: "Work & Modern Life",
            estimatedMinutes: 4,
            summaryEnglish: "How small German craft businesses are testing a compressed four-day schedule to attract skilled workers and improve rest.",
            paragraphs: [
                ReadingParagraph(
                    id: "p1",
                    speaker: nil,
                    germanText: "Immer mehr kleine Betriebe in Deutschland testen die Vier-Tage-Woche. Besonders im Handwerk suchen viele Firmen dringend nach neuen Fachkräften.",
                    englishTranslation: "More and more small businesses in Germany are testing the four-day week. Especially in the skilled trades, many companies are urgently looking for new qualified workers."
                ),
                ReadingParagraph(
                    id: "p2",
                    speaker: nil,
                    germanText: "In einer Schreinerei bei Freiburg arbeiten die Angestellten seit einem halben Jahr nur noch von Montag bis Donnerstag. Dafür dauert der Arbeitstag jetzt neun statt acht Stunden.",
                    englishTranslation: "In a carpentry workshop near Freiburg, employees have been working only from Monday to Thursday for the past six months. In return, the workday now lasts nine hours instead of eight."
                ),
                ReadingParagraph(
                    id: "p3",
                    speaker: nil,
                    germanText: "Das Ergebnis überrascht selbst den Geschäftsführer: Die Produktivität ist gleich geblieben, während die Krankmeldungen deutlich zurückgegangen sind. Außerdem haben sich innerhalb kurzer Zeit doppelt so viele Bewerber gemeldet wie im Vorjahr.",
                    englishTranslation: "The result surprises even the managing director: productivity has stayed the same, while sick-leave reports have decreased significantly. In addition, twice as many applicants applied within a short time compared to the previous year."
                )
            ],
            glossary: [
                "betriebe": WordGlossaryEntry(
                    normalizedKey: "betriebe",
                    surfaceWord: "Betriebe",
                    lemma: "der Betrieb",
                    partOfSpeech: "Noun",
                    englishMeaning: "business, company, enterprise, workshop",
                    article: "der",
                    pluralForm: "die Betriebe",
                    verbForms: nil,
                    exampleGerman: "Unser Betrieb bildet jedes Jahr zwei Lehrlinge aus.",
                    exampleEnglish: "Our company trains two apprentices every year."
                ),
                "handwerk": WordGlossaryEntry(
                    normalizedKey: "handwerk",
                    surfaceWord: "Handwerk",
                    lemma: "das Handwerk",
                    partOfSpeech: "Noun",
                    englishMeaning: "skilled trades, craftsmanship",
                    article: "das",
                    pluralForm: "die Handwerke (rarely plural)",
                    verbForms: nil,
                    exampleGerman: "Das Handwerk hat in Süddeutschland eine lange Tradition.",
                    exampleEnglish: "Skilled trades have a long tradition in southern Germany."
                ),
                "fachkräften": WordGlossaryEntry(
                    normalizedKey: "fachkräften",
                    surfaceWord: "Fachkräften",
                    lemma: "die Fachkraft",
                    partOfSpeech: "Noun",
                    englishMeaning: "skilled worker, qualified specialist",
                    article: "die",
                    pluralForm: "die Fachkräfte",
                    verbForms: nil,
                    exampleGerman: "In der Pflege fehlt es an erfahrenen Fachkräften.",
                    exampleEnglish: "There is a shortage of experienced specialists in nursing."
                ),
                "schreinerei": WordGlossaryEntry(
                    normalizedKey: "schreinerei",
                    surfaceWord: "Schreinerei",
                    lemma: "die Schreinerei",
                    partOfSpeech: "Noun",
                    englishMeaning: "carpentry workshop, joinery",
                    article: "die",
                    pluralForm: "die Schreinereien",
                    verbForms: nil,
                    exampleGerman: "Wir haben den Esstisch in einer lokalen Schreinerei bestellt.",
                    exampleEnglish: "We ordered the dining table from a local carpentry shop."
                ),
                "angestellten": WordGlossaryEntry(
                    normalizedKey: "angestellten",
                    surfaceWord: "Angestellten",
                    lemma: "der/die Angestellte",
                    partOfSpeech: "Noun",
                    englishMeaning: "salaried employee, staff member",
                    article: "der / die",
                    pluralForm: "die Angestellten",
                    verbForms: nil,
                    exampleGerman: "Alle Angestellten erhalten ein kostenloses Deutschlandticket.",
                    exampleEnglish: "All employees receive a free Germany transit ticket."
                ),
                "geschäftsführer": WordGlossaryEntry(
                    normalizedKey: "geschäftsführer",
                    surfaceWord: "Geschäftsführer",
                    lemma: "der Geschäftsführer",
                    partOfSpeech: "Noun",
                    englishMeaning: "managing director, CEO",
                    article: "der",
                    pluralForm: "die Geschäftsführer",
                    verbForms: nil,
                    exampleGerman: "Der Geschäftsführer hat den neuen Vertrag unterschrieben.",
                    exampleEnglish: "The managing director signed the new contract."
                ),
                "krankmeldungen": WordGlossaryEntry(
                    normalizedKey: "krankmeldungen",
                    surfaceWord: "Krankmeldungen",
                    lemma: "die Krankmeldung",
                    partOfSpeech: "Noun",
                    englishMeaning: "sick leave notice, reporting ill",
                    article: "die",
                    pluralForm: "die Krankmeldungen",
                    verbForms: nil,
                    exampleGerman: "Bitte schicken Sie Ihre Krankmeldung bis neun Uhr ans Büro.",
                    exampleEnglish: "Please send your sick notice to the office by nine o'clock."
                ),
                "zurückgegangen": WordGlossaryEntry(
                    normalizedKey: "zurückgegangen",
                    surfaceWord: "zurückgegangen",
                    lemma: "zurückgehen",
                    partOfSpeech: "Verb",
                    englishMeaning: "to decrease, decline, go back",
                    article: nil,
                    pluralForm: nil,
                    verbForms: "geht zurück · ging zurück · ist zurückgegangen",
                    exampleGerman: "Die Zahl der Beschwerden ist im Herbst stark zurückgegangen.",
                    exampleEnglish: "The number of complaints dropped sharply in autumn."
                ),
                "bewerber": WordGlossaryEntry(
                    normalizedKey: "bewerber",
                    surfaceWord: "Bewerber",
                    lemma: "der Bewerber",
                    partOfSpeech: "Noun",
                    englishMeaning: "applicant, candidate",
                    article: "der",
                    pluralForm: "die Bewerber",
                    verbForms: nil,
                    exampleGerman: "Wir laden drei Bewerber zum Vorstellungsgespräch ein.",
                    exampleEnglish: "We are inviting three applicants to the job interview."
                ),
                "vorjahr": WordGlossaryEntry(
                    normalizedKey: "vorjahr",
                    surfaceWord: "Vorjahr",
                    lemma: "das Vorjahr",
                    partOfSpeech: "Noun",
                    englishMeaning: "previous year, last year",
                    article: "das",
                    pluralForm: "die Vorjahre",
                    verbForms: nil,
                    exampleGerman: "Der Umsatz lag höher als im Vorjahr.",
                    exampleEnglish: "Revenue was higher than in the previous year."
                )
            ],
            questions: [
                ReadingComprehensionQuestion(
                    id: "q1",
                    prompt: "Why are many craft businesses in Germany experimenting with the four-day week?",
                    options: [
                        "To attract urgently needed skilled workers",
                        "Because a new federal law requires shorter workweeks",
                        "To reduce electricity costs in winter"
                    ],
                    correctIndex: 0,
                    explanation: "The first paragraph notes that firms in the skilled trades ('im Handwerk') are urgently looking for qualified workers ('dringend nach neuen Fachkräften')."
                ),
                ReadingComprehensionQuestion(
                    id: "q2",
                    prompt: "How did the carpentry shop near Freiburg organize the new schedule?",
                    options: [
                        "Employees work Monday to Thursday for nine hours a day",
                        "Employees work half days from Monday to Saturday",
                        "Employees took a 20% salary reduction for working fewer hours"
                    ],
                    correctIndex: 0,
                    explanation: "Paragraph 2 explains they work Monday through Thursday, and the workday lasts nine hours instead of eight ('neun statt acht Stunden')."
                ),
                ReadingComprehensionQuestion(
                    id: "q3",
                    prompt: "What effect did the change have on the company?",
                    options: [
                        "Sick leave dropped and twice as many applicants applied",
                        "Productivity fell slightly, but customer satisfaction rose",
                        "The managing director decided to end the trial after six months"
                    ],
                    correctIndex: 0,
                    explanation: "Paragraph 3 states that productivity remained equal, sick notices decreased ('Krankmeldungen deutlich zurückgegangen'), and applications doubled."
                )
            ],
            sourceStatus: .bundledOffline
        ),

        // Passage 2: B1 Dialogue
        ReadingPassage(
            id: "read-b1-apartment-dialogue",
            titleGerman: "Gespräch im Hausflur: Das Paket und die Heizung",
            titleEnglish: "Hallway Conversation: The Parcel and the Heating",
            level: .b1,
            format: .dialogue,
            topic: "Daily Life & Housing",
            estimatedMinutes: 3,
            summaryEnglish: "Two neighbors in an apartment building discuss a delivered package and an upcoming heating repair.",
            paragraphs: [
                ReadingParagraph(
                    id: "d1",
                    speaker: "Frau Yilmaz",
                    germanText: "Guten Abend, Herr Lindner! Gut, dass ich Sie treffe. Der Zusteller hat heute Vormittag ein Paket für Sie bei mir abgegeben.",
                    englishTranslation: "Good evening, Mr. Lindner! Good thing I ran into you. The delivery driver dropped off a parcel for you at my place this morning."
                ),
                ReadingParagraph(
                    id: "d2",
                    speaker: "Herr Lindner",
                    germanText: "Ach, vielen Dank! Ich hatte schon befürchtet, dass ich es erst morgen in der Postfiliale abholen muss. Übrigens: Funktioniert bei Ihnen die Heizung im Wohnzimmer?",
                    englishTranslation: "Oh, thank you very much! I had already feared that I wouldn't be able to pick it up at the post office branch until tomorrow. By the way: is the heating in your living room working?"
                ),
                ReadingParagraph(
                    id: "d3",
                    speaker: "Frau Yilmaz",
                    germanText: "Nein, seit gestern Abend bleibt der Heizkörper lauwarm. Ich habe der Hausverwaltung bereits eine Nachricht geschrieben. Morgen früh um acht Uhr kommt ein Handwerker vorbei, um den Druck im Keller zu prüfen.",
                    englishTranslation: "No, since yesterday evening the radiator has stayed lukewarm. I already sent a message to the property management. Tomorrow morning at eight o'clock a technician is stopping by to check the pressure in the basement."
                )
            ],
            glossary: [
                "zusteller": WordGlossaryEntry(
                    normalizedKey: "zusteller",
                    surfaceWord: "Zusteller",
                    lemma: "der Zusteller",
                    partOfSpeech: "Noun",
                    englishMeaning: "delivery driver, mail carrier",
                    article: "der",
                    pluralForm: "die Zusteller",
                    verbForms: nil,
                    exampleGerman: "Der Zusteller hat zweimal an der Tür geklingelt.",
                    exampleEnglish: "The delivery person rang the doorbell twice."
                ),
                "paket": WordGlossaryEntry(
                    normalizedKey: "paket",
                    surfaceWord: "Paket",
                    lemma: "das Paket",
                    partOfSpeech: "Noun",
                    englishMeaning: "parcel, package",
                    article: "das",
                    pluralForm: "die Pakete",
                    verbForms: nil,
                    exampleGerman: "Ich muss noch ein Paket zur Post bringen.",
                    exampleEnglish: "I still have to take a parcel to the post office."
                ),
                "abgegeben": WordGlossaryEntry(
                    normalizedKey: "abgegeben",
                    surfaceWord: "abgegeben",
                    lemma: "abgeben",
                    partOfSpeech: "Verb",
                    englishMeaning: "to hand in, drop off, deliver",
                    article: nil,
                    pluralForm: nil,
                    verbForms: "gibt ab · gab ab · hat abgegeben",
                    exampleGerman: "Kannst du den Schlüssel bitte beim Nachbarn abgeben?",
                    exampleEnglish: "Can you please drop the key off with the neighbor?"
                ),
                "befürchtet": WordGlossaryEntry(
                    normalizedKey: "befürchtet",
                    surfaceWord: "befürchtet",
                    lemma: "befürchten",
                    partOfSpeech: "Verb",
                    englishMeaning: "to fear, suspect, worry that",
                    article: nil,
                    pluralForm: nil,
                    verbForms: "befürchtet · befürchtete · hat befürchtet",
                    exampleGerman: "Experten befürchten, dass die Preise weiter steigen.",
                    exampleEnglish: "Experts fear that prices will continue to rise."
                ),
                "postfiliale": WordGlossaryEntry(
                    normalizedKey: "postfiliale",
                    surfaceWord: "Postfiliale",
                    lemma: "die Postfiliale",
                    partOfSpeech: "Noun",
                    englishMeaning: "post office branch",
                    article: "die",
                    pluralForm: "die Postfilialen",
                    verbForms: nil,
                    exampleGerman: "Die nächste Postfiliale schließt leider schon um 18 Uhr.",
                    exampleEnglish: "Unfortunately, the nearest post office branch closes at 6 p.m."
                ),
                "heizkörper": WordGlossaryEntry(
                    normalizedKey: "heizkörper",
                    surfaceWord: "Heizkörper",
                    lemma: "der Heizkörper",
                    partOfSpeech: "Noun",
                    englishMeaning: "radiator",
                    article: "der",
                    pluralForm: "die Heizkörper",
                    verbForms: nil,
                    exampleGerman: "Vor dem Winter sollte man die Heizkörper entlüften.",
                    exampleEnglish: "Before winter, you should bleed the radiators."
                ),
                "hausverwaltung": WordGlossaryEntry(
                    normalizedKey: "hausverwaltung",
                    surfaceWord: "Hausverwaltung",
                    lemma: "die Hausverwaltung",
                    partOfSpeech: "Noun",
                    englishMeaning: "property management, building administration",
                    article: "die",
                    pluralForm: "die Hausverwaltungen",
                    verbForms: nil,
                    exampleGerman: "Die Hausverwaltung kümmert sich um Reparaturen im Treppenhaus.",
                    exampleEnglish: "Property management takes care of repairs in the stairwell."
                )
            ],
            questions: [
                ReadingComprehensionQuestion(
                    id: "d-q1",
                    prompt: "Why is Herr Lindner relieved at the beginning of the conversation?",
                    options: [
                        "He doesn't have to go to the post office tomorrow to pick up his parcel",
                        "Frau Yilmaz repaired his radiator on her own",
                        "The landlord lowered the monthly heating fee"
                    ],
                    correctIndex: 0,
                    explanation: "Herr Lindner says he had feared ('befürchtet') he would have to pick up the package at the post office branch ('Postfiliale') the next day."
                ),
                ReadingComprehensionQuestion(
                    id: "d-q2",
                    prompt: "What action did Frau Yilmaz already take regarding the heating issue?",
                    options: [
                        "She messaged the property management, and a technician is coming at 8 a.m.",
                        "She turned off the main water valve in the basement",
                        "She called an emergency plumber at her own expense"
                    ],
                    correctIndex: 0,
                    explanation: "She sent a message to the 'Hausverwaltung', and a technician ('Handwerker') will check the pressure in the basement tomorrow at 8:00 a.m."
                )
            ],
            sourceStatus: .bundledOffline
        ),

        // Passage 3: NEW B1 Everyday Story
        ReadingPassage(
            id: "read-b1-community-garden",
            titleGerman: "Der Nachbarschaftsgarten im Innenhof",
            titleEnglish: "The Neighborhood Garden in the Courtyard",
            level: .b1,
            format: .story,
            topic: "Relationships & Community",
            estimatedMinutes: 4,
            summaryEnglish: "How residents in a Leipzig apartment block transformed a gray courtyard into a shared vegetable garden and met their neighbors.",
            paragraphs: [
                ReadingParagraph(
                    id: "cg1",
                    speaker: nil,
                    germanText: "Drei Jahre lang wohnte ich in einem großen Mehrfamilienhaus in Leipzig, ohne meine Nachbarn wirklich zu kennen. Im grauen Innenhof standen nur Fahrräder und Mülltonnen.",
                    englishTranslation: "For three years I lived in a large apartment building in Leipzig without really knowing my neighbors. In the gray courtyard stood only bicycles and trash bins."
                ),
                ReadingParagraph(
                    id: "cg2",
                    speaker: nil,
                    germanText: "Im letzten Frühling hängte eine Studentin aus dem dritten Stock einen Zettel an die Haustür: Sie schlug vor, gemeinsam Hochbeete für Kräuter und Tomaten aufzubauen. Nachdem der Vermieter zugestimmt hatte, trafen wir uns an einem Samstag im April.",
                    englishTranslation: "Last spring, a university student from the third floor taped a note to the front door: she suggested building raised garden beds together for herbs and tomatoes. After the landlord agreed, we met on a Saturday in April."
                ),
                ReadingParagraph(
                    id: "cg3",
                    speaker: nil,
                    germanText: "Heute gießen wir abwechselnd die Pflanzen und sitzen abends oft auf einer Holzbank zusammen. Aus Fremden ist eine hilfsbereite Hausgemeinschaft geworden.",
                    englishTranslation: "Today we take turns watering the plants and often sit together on a wooden bench in the evening. Strangers have turned into a helpful house community."
                )
            ],
            glossary: [
                "mehrfamilienhaus": WordGlossaryEntry(
                    normalizedKey: "mehrfamilienhaus",
                    surfaceWord: "Mehrfamilienhaus",
                    lemma: "das Mehrfamilienhaus",
                    partOfSpeech: "Noun",
                    englishMeaning: "multi-family apartment building",
                    article: "das",
                    pluralForm: "die Mehrfamilienhäuser",
                    verbForms: nil,
                    exampleGerman: "Wir wohnen im zweiten Stock eines alten Mehrfamilienhauses.",
                    exampleEnglish: "We live on the second floor of an old apartment building."
                ),
                "innenhof": WordGlossaryEntry(
                    normalizedKey: "innenhof",
                    surfaceWord: "Innenhof",
                    lemma: "der Innenhof",
                    partOfSpeech: "Noun",
                    englishMeaning: "inner courtyard",
                    article: "der",
                    pluralForm: "die Innenhöfe",
                    verbForms: nil,
                    exampleGerman: "Das Schlafzimmer liegt ruhig zum Innenhof hinaus.",
                    exampleEnglish: "The bedroom faces the quiet inner courtyard."
                ),
                "hochbeete": WordGlossaryEntry(
                    normalizedKey: "hochbeete",
                    surfaceWord: "Hochbeete",
                    lemma: "das Hochbeet",
                    partOfSpeech: "Noun",
                    englishMeaning: "raised garden bed",
                    article: "das",
                    pluralForm: "die Hochbeete",
                    verbForms: nil,
                    exampleGerman: "In einem Hochbeet wachsen Kräuter und Salat besonders gut.",
                    exampleEnglish: "Herbs and lettuce grow especially well in a raised garden bed."
                ),
                "zugestimmt": WordGlossaryEntry(
                    normalizedKey: "zugestimmt",
                    surfaceWord: "zugestimmt",
                    lemma: "zustimmen",
                    partOfSpeech: "Verb",
                    englishMeaning: "to agree, consent, approve (+ Dativ)",
                    article: nil,
                    pluralForm: nil,
                    verbForms: "stimmt zu · stimmte zu · hat zugestimmt",
                    exampleGerman: "Der Betriebsrat hat dem neuen Vorschlag sofort zugestimmt.",
                    exampleEnglish: "The works council immediately approved the new proposal."
                ),
                "abwechselnd": WordGlossaryEntry(
                    normalizedKey: "abwechselnd",
                    surfaceWord: "abwechselnd",
                    lemma: "abwechselnd",
                    partOfSpeech: "Adverb",
                    englishMeaning: "by turns, alternately",
                    article: nil,
                    pluralForm: nil,
                    verbForms: nil,
                    exampleGerman: "Auf langen Fahrten fahren mein Bruder und ich abwechselnd.",
                    exampleEnglish: "On long trips my brother and I take turns driving."
                ),
                "hausgemeinschaft": WordGlossaryEntry(
                    normalizedKey: "hausgemeinschaft",
                    surfaceWord: "Hausgemeinschaft",
                    lemma: "die Hausgemeinschaft",
                    partOfSpeech: "Noun",
                    englishMeaning: "community of residents in a building",
                    article: "die",
                    pluralForm: "die Hausgemeinschaften",
                    verbForms: nil,
                    exampleGerman: "Unsere Hausgemeinschaft feiert im Sommer ein kleines Hof-Fest.",
                    exampleEnglish: "Our building community celebrates a small courtyard party in summer."
                )
            ],
            questions: [
                ReadingComprehensionQuestion(
                    id: "cg-q1",
                    prompt: "How did the courtyard project start?",
                    options: [
                        "A student from the third floor posted a note suggesting raised garden beds",
                        "The city council required all apartment buildings to plant trees",
                        "A professional landscaping firm rented the courtyard"
                    ],
                    correctIndex: 0,
                    explanation: "Paragraph 2 mentions that a student from the third floor put up a note ('einen Zettel an die Haustür') proposing raised beds ('Hochbeete')."
                ),
                ReadingComprehensionQuestion(
                    id: "cg-q2",
                    prompt: "How do the neighbors care for the plants today?",
                    options: [
                        "They take turns watering them ('gießen wir abwechselnd die Pflanzen')",
                        "They hired a caretaker to water them every morning",
                        "Each floor only waters the garden during winter"
                    ],
                    correctIndex: 0,
                    explanation: "Paragraph 3 states 'Heute gießen wir abwechselnd die Pflanzen' (we take turns watering the plants)."
                )
            ],
            sourceStatus: .bundledOffline
        ),

        // Passage 4: B2 Everyday Story
        ReadingPassage(
            id: "read-b2-night-train",
            titleGerman: "Nachtzug nach Wien: Zwischen Verspätung und Entschleunigung",
            titleEnglish: "Night Train to Vienna: Between Delay and Slowing Down",
            level: .b2,
            format: .story,
            topic: "Travel & Mobility",
            estimatedMinutes: 5,
            summaryEnglish: "A first-person narrative about choosing an overnight train over a short-haul flight, and an unexpected conversation in the dining car.",
            paragraphs: [
                ReadingParagraph(
                    id: "s1",
                    speaker: nil,
                    germanText: "Ursprünglich wollte ich nach Wien fliegen, um am nächsten Morgen ausgeschlafen an der Konferenz teilzunehmen. Doch auf Anraten einer Kollegin entschied ich mich kurzfristig für den Nachtzug – eine Wahl, die sich trotz einer einstündigen Verspätung als Glücksfall erwies.",
                    englishTranslation: "Originally I wanted to fly to Vienna so I could attend the conference well-rested the next morning. Yet on the advice of a colleague, I decided on short notice to take the night train—a choice that turned out to be a stroke of luck despite a one-hour delay."
                ),
                ReadingParagraph(
                    id: "s2",
                    speaker: nil,
                    germanText: "Als unser Zug wegen einer Weichenstörung bei Nürnberg auf freier Strecke hielt, suchte ich den Speisewagen auf. Dort kam ich mit einem Architekten ins Gespräch, der zufällig auf derselben Tagung einen Vortrag über nachhaltigen Städtebau halten sollte.",
                    englishTranslation: "When our train stopped on the open track near Nuremberg due to a track-switch malfunction, I headed to the dining car. There I struck up a conversation with an architect who happened to be scheduled to give a talk on sustainable urban planning at the very same conference."
                ),
                ReadingParagraph(
                    id: "s3",
                    speaker: nil,
                    germanText: "Während draußen die Lichter der Kleinstädte vorbeizogen, tauschten wir unsere Erfahrungen aus. Als wir schließlich bei Sonnenaufgang am Wiener Hauptbahnhof eintrafen, hatten wir bereits den Grundstein für ein gemeinsames Projekt gelegt.",
                    englishTranslation: "While the lights of small towns glided past outside, we exchanged experiences. By the time we finally arrived at Vienna Central Station at sunrise, we had already laid the foundation for a joint project."
                )
            ],
            glossary: [
                "anraten": WordGlossaryEntry(
                    normalizedKey: "anraten",
                    surfaceWord: "Anraten",
                    lemma: "das Anraten",
                    partOfSpeech: "Noun",
                    englishMeaning: "advice, recommendation (often: auf Anraten + Gen.)",
                    article: "das",
                    pluralForm: "no plural",
                    verbForms: nil,
                    exampleGerman: "Auf Anraten meines Arztes mache ich jeden Tag einen Spaziergang.",
                    exampleEnglish: "On my doctor's advice, I take a walk every day."
                ),
                "glücksfall": WordGlossaryEntry(
                    normalizedKey: "glücksfall",
                    surfaceWord: "Glücksfall",
                    lemma: "der Glücksfall",
                    partOfSpeech: "Noun",
                    englishMeaning: "stroke of luck, fortunate turn of events",
                    article: "der",
                    pluralForm: "die Glücksfälle",
                    verbForms: nil,
                    exampleGerman: "Die Begegnung erwies sich im Nachhinein als echter Glücksfall.",
                    exampleEnglish: "The encounter proved to be a real stroke of luck in hindsight."
                ),
                "erwies": WordGlossaryEntry(
                    normalizedKey: "erwies",
                    surfaceWord: "erwies",
                    lemma: "sich erweisen (als)",
                    partOfSpeech: "Verb",
                    englishMeaning: "to prove to be, turn out to be",
                    article: nil,
                    pluralForm: nil,
                    verbForms: "erweist sich · erwies sich · hat sich erwiesen",
                    exampleGerman: "Die anfängliche Sorge erwies sich schnell als unbegründet.",
                    exampleEnglish: "The initial worry quickly proved to be unfounded."
                ),
                "weichenstörung": WordGlossaryEntry(
                    normalizedKey: "weichenstörung",
                    surfaceWord: "Weichenstörung",
                    lemma: "die Weichenstörung",
                    partOfSpeech: "Noun",
                    englishMeaning: "track switch malfunction (railways)",
                    article: "die",
                    pluralForm: "die Weichenstörungen",
                    verbForms: nil,
                    exampleGerman: "Wegen einer Weichenstörung verzögert sich die Weiterfahrt.",
                    exampleEnglish: "Due to a track-switch fault, the onward journey is delayed."
                ),
                "speisewagen": WordGlossaryEntry(
                    normalizedKey: "speisewagen",
                    surfaceWord: "Speisewagen",
                    lemma: "der Speisewagen",
                    partOfSpeech: "Noun",
                    englishMeaning: "dining car, restaurant carriage",
                    article: "der",
                    pluralForm: "die Speisewagen",
                    verbForms: nil,
                    exampleGerman: "Im Speisewagen gab es frischen Kaffee und warme Suppe.",
                    exampleEnglish: "In the dining car there was fresh coffee and warm soup."
                ),
                "tagung": WordGlossaryEntry(
                    normalizedKey: "tagung",
                    surfaceWord: "Tagung",
                    lemma: "die Tagung",
                    partOfSpeech: "Noun",
                    englishMeaning: "conference, symposium, convention",
                    article: "die",
                    pluralForm: "die Tagungen",
                    verbForms: nil,
                    exampleGerman: "Die jährliche Tagung findet diesmal in Wien statt.",
                    exampleEnglish: "The annual conference is taking place in Vienna this time."
                ),
                "grundstein": WordGlossaryEntry(
                    normalizedKey: "grundstein",
                    surfaceWord: "Grundstein",
                    lemma: "der Grundstein",
                    partOfSpeech: "Noun",
                    englishMeaning: "foundation stone, cornerstone",
                    article: "der",
                    pluralForm: "die Grundsteine",
                    verbForms: nil,
                    exampleGerman: "Mit diesem Vertrag legen wir den Grundstein für unsere Zusammenarbeit.",
                    exampleEnglish: "With this contract we lay the foundation for our cooperation."
                )
            ],
            questions: [
                ReadingComprehensionQuestion(
                    id: "s-q1",
                    prompt: "Why did the narrator decide to take the night train instead of flying?",
                    options: [
                        "On the recommendation of a colleague ('auf Anraten einer Kollegin')",
                        "Because all flights to Vienna were canceled due to fog",
                        "Because the company prohibited air travel within Central Europe"
                    ],
                    correctIndex: 0,
                    explanation: "Paragraph 1 says 'auf Anraten einer Kollegin entschied ich mich kurzfristig für den Nachtzug'."
                ),
                ReadingComprehensionQuestion(
                    id: "s-q2",
                    prompt: "Why did the train stop near Nuremberg?",
                    options: [
                        "There was a track-switch malfunction ('wegen einer Weichenstörung')",
                        "The dining car needed to be restocked",
                        "A snowstorm blocked the border crossing"
                    ],
                    correctIndex: 0,
                    explanation: "Paragraph 2 mentions 'wegen einer Weichenstörung bei Nürnberg'."
                ),
                ReadingComprehensionQuestion(
                    id: "s-q3",
                    prompt: "What does the idiom 'den Grundstein für etwas legen' mean in paragraph 3?",
                    options: [
                        "To lay the foundation for something",
                        "To postpone a decision until later",
                        "To inspect a historic building in Vienna"
                    ],
                    correctIndex: 0,
                    explanation: "'Den Grundstein legen' literally means 'to lay the foundation stone' and is commonly used in B2 German for starting a project or partnership."
                )
            ],
            sourceStatus: .bundledOffline
        ),

        // Passage 5: B2 Article
        ReadingPassage(
            id: "read-b2-right-to-repair",
            titleGerman: "Reparieren statt Wegwerfen: Neue Regeln für Elektronik",
            titleEnglish: "Repair Instead of Throw Away: New Rules for Electronics",
            level: .b2,
            format: .article,
            topic: "Environment & Consumer Rights",
            estimatedMinutes: 5,
            summaryEnglish: "An analysis of how repair cafés and new European right-to-repair regulations are changing consumer habits in German cities.",
            paragraphs: [
                ReadingParagraph(
                    id: "r1",
                    speaker: nil,
                    germanText: "Jahrelang galt es als selbstverständlich, defekte Haushaltsgeräte einfach durch neue zu ersetzen. Oft überstiegen die Kosten einer Reparatur den Neupreis, oder benötigte Ersatzteile waren nach Ablauf der Garantie schlichtweg nicht mehr erhältlich.",
                    englishTranslation: "For years it was taken for granted to simply replace defective household appliances with new ones. Often the cost of a repair exceeded the price of a new unit, or required spare parts were simply no longer available after the warranty expired."
                ),
                ReadingParagraph(
                    id: "r2",
                    speaker: nil,
                    germanText: "Mit dem sogenannten Recht auf Reparatur verpflichtet die Europäische Union Hersteller künftig dazu, Ersatzteile zu angemessenen Preisen bereitzustellen. Gleichzeitig erleben ehrenamtliche Reparatur-Cafés in vielen deutschen Städten einen enormen Zulauf.",
                    englishTranslation: "With the so-called Right to Repair, the European Union will in future oblige manufacturers to make spare parts available at reasonable prices. At the same time, volunteer repair cafés in many German cities are experiencing huge popularity."
                )
            ],
            glossary: [
                "haushaltsgeräte": WordGlossaryEntry(
                    normalizedKey: "haushaltsgeräte",
                    surfaceWord: "Haushaltsgeräte",
                    lemma: "das Haushaltsgerät",
                    partOfSpeech: "Noun",
                    englishMeaning: "household appliance",
                    article: "das",
                    pluralForm: "die Haushaltsgeräte",
                    verbForms: nil,
                    exampleGerman: "Moderne Haushaltsgeräte verbrauchen deutlich weniger Strom.",
                    exampleEnglish: "Modern household appliances consume significantly less electricity."
                ),
                "ersetzen": WordGlossaryEntry(
                    normalizedKey: "ersetzen",
                    surfaceWord: "ersetzen",
                    lemma: "ersetzen",
                    partOfSpeech: "Verb",
                    englishMeaning: "to replace, substitute, reimburse",
                    article: nil,
                    pluralForm: nil,
                    verbForms: "ersetzt · ersetzte · hat ersetzt",
                    exampleGerman: "Wir mussten den alten Akku durch einen neuen ersetzen.",
                    exampleEnglish: "We had to replace the old battery with a new one."
                ),
                "ersatzteile": WordGlossaryEntry(
                    normalizedKey: "ersatzteile",
                    surfaceWord: "Ersatzteile",
                    lemma: "das Ersatzteil",
                    partOfSpeech: "Noun",
                    englishMeaning: "spare part, replacement part",
                    article: "das",
                    pluralForm: "die Ersatzteile",
                    verbForms: nil,
                    exampleGerman: "Der Hersteller liefert Ersatzteile innerhalb von drei Werktagen.",
                    exampleEnglish: "The manufacturer delivers spare parts within three working days."
                ),
                "garantie": WordGlossaryEntry(
                    normalizedKey: "garantie",
                    surfaceWord: "Garantie",
                    lemma: "die Garantie",
                    partOfSpeech: "Noun",
                    englishMeaning: "warranty, guarantee",
                    article: "die",
                    pluralForm: "die Garantien",
                    verbForms: nil,
                    exampleGerman: "Auf die Kaffeemaschine gibt es zwei Jahre Garantie.",
                    exampleEnglish: "There is a two-year warranty on the coffee machine."
                ),
                "verpflichtet": WordGlossaryEntry(
                    normalizedKey: "verpflichtet",
                    surfaceWord: "verpflichtet",
                    lemma: "verpflichten",
                    partOfSpeech: "Verb",
                    englishMeaning: "to oblige, commit, require by law",
                    article: nil,
                    pluralForm: nil,
                    verbForms: "verpflichtet · verpflichtete · hat verpflichtet",
                    exampleGerman: "Der Vertrag verpflichtet beide Seiten zur Geheimhaltung.",
                    exampleEnglish: "The contract obliges both parties to confidentiality."
                ),
                "zulauf": WordGlossaryEntry(
                    normalizedKey: "zulauf",
                    surfaceWord: "Zulauf",
                    lemma: "der Zulauf",
                    partOfSpeech: "Noun",
                    englishMeaning: "influx of people, popularity, high turnout",
                    article: "der",
                    pluralForm: "no plural",
                    verbForms: nil,
                    exampleGerman: "Der neue Wochenmarkt erfreut sich großen Zulaufs.",
                    exampleEnglish: "The new weekly market is enjoying a big turnout."
                )
            ],
            questions: [
                ReadingComprehensionQuestion(
                    id: "r-q1",
                    prompt: "Why did consumers previously avoid repairing broken household appliances?",
                    options: [
                        "Repairs often cost more than a new device, or spare parts were unavailable",
                        "Repairing electrical devices at home was illegal in Germany",
                        "Warranties lasted for ten years on all electronics"
                    ],
                    correctIndex: 0,
                    explanation: "Paragraph 1 explains that repair costs often exceeded the price of a new item ('überstiegen die Kosten... den Neupreis') or spare parts were unavailable ('nicht mehr erhältlich')."
                ),
                ReadingComprehensionQuestion(
                    id: "r-q2",
                    prompt: "What does the new EU Right to Repair require from manufacturers?",
                    options: [
                        "To provide spare parts at reasonable prices",
                        "To offer free repairs for the entire lifetime of a product",
                        "To open their own volunteer repair cafés in every city"
                    ],
                    correctIndex: 0,
                    explanation: "Paragraph 2 notes that manufacturers are obliged to provide spare parts at reasonable prices ('Ersatzteile zu angemessenen Preisen bereitzustellen')."
                )
            ],
            sourceStatus: .bundledOffline
        ),

        // Passage 6: NEW B2 Dialogue (Salary & Sabbatical Negotiation)
        ReadingPassage(
            id: "read-b2-career-negotiation",
            titleGerman: "Mitarbeitergespräch: Weiterbildung und Sabbatical",
            titleEnglish: "Annual Review: Professional Training and Sabbatical",
            level: .b2,
            format: .dialogue,
            topic: "Work & Career",
            estimatedMinutes: 5,
            summaryEnglish: "An experienced project manager negotiates a company-sponsored certification and a two-month sabbatical with her department head.",
            paragraphs: [
                ReadingParagraph(
                    id: "cn1",
                    speaker: "Elena (Projektleiterin)",
                    germanText: "Herr Dr. Krämer, da wir das Softwareprojekt erfolgreich abgeschlossen haben, möchte ich unser heutiges Jahresgespräch nutzen, um über meine berufliche Weiterentwicklung zu sprechen.",
                    englishTranslation: "Dr. Krämer, since we successfully completed the software project, I would like to use today's annual review to talk about my professional development."
                ),
                ReadingParagraph(
                    id: "cn2",
                    speaker: "Dr. Krämer",
                    germanText: "Sehr gern, Elena. Ihr Einsatz hat maßgeblich dazu beigetragen, dass wir den Zeitplan einhalten konnten. Welche Schritte schweben Ihnen für das kommende Jahr vor?",
                    englishTranslation: "Very gladly, Elena. Your commitment contributed significantly to our keeping on schedule. What steps do you have in mind for the coming year?"
                ),
                ReadingParagraph(
                    id: "cn3",
                    speaker: "Elena (Projektleiterin)",
                    germanText: "Einerseits würde ich gern eine berufsbegleitende Weiterbildung im Bereich IT-Sicherheit absolvieren. Andererseits wünsche ich mir im Spätsommer eine zweimonatige Auszeit, für die ich bereits Überstunden angesammelt habe.",
                    englishTranslation: "On the one hand, I would like to complete a part-time professional certification in IT security alongside work. On the other hand, I would like a two-month sabbatical in late summer, for which I have already accumulated overtime."
                )
            ],
            glossary: [
                "jahresgespräch": WordGlossaryEntry(
                    normalizedKey: "jahresgespräch",
                    surfaceWord: "Jahresgespräch",
                    lemma: "das Jahresgespräch",
                    partOfSpeech: "Noun",
                    englishMeaning: "annual performance review",
                    article: "das",
                    pluralForm: "die Jahresgespräche",
                    verbForms: nil,
                    exampleGerman: "Im Jahresgespräch werden Ziele und Gehalt für das nächste Jahr besprochen.",
                    exampleEnglish: "In the annual review, goals and salary for next year are discussed."
                ),
                "maßgeblich": WordGlossaryEntry(
                    normalizedKey: "maßgeblich",
                    surfaceWord: "maßgeblich",
                    lemma: "maßgeblich",
                    partOfSpeech: "Adjective / Adverb",
                    englishMeaning: "decisively, significantly, substantially",
                    article: nil,
                    pluralForm: nil,
                    verbForms: nil,
                    exampleGerman: "Sie war maßgeblich an der Entwicklung des neuen Produkts beteiligt.",
                    exampleEnglish: "She was significantly involved in developing the new product."
                ),
                "einhalten": WordGlossaryEntry(
                    normalizedKey: "einhalten",
                    surfaceWord: "einhalten",
                    lemma: "einhalten",
                    partOfSpeech: "Verb",
                    englishMeaning: "to keep to, comply with, meet (a deadline or schedule)",
                    article: nil,
                    pluralForm: nil,
                    verbForms: "hält ein · hielt ein · hat eingehalten",
                    exampleGerman: "Trotz Lieferschwierigkeiten konnten wir die Frist einhalten.",
                    exampleEnglish: "Despite delivery difficulties, we managed to meet the deadline."
                ),
                "weiterbildung": WordGlossaryEntry(
                    normalizedKey: "weiterbildung",
                    surfaceWord: "Weiterbildung",
                    lemma: "die Weiterbildung",
                    partOfSpeech: "Noun",
                    englishMeaning: "further education, professional training",
                    article: "die",
                    pluralForm: "die Weiterbildungen",
                    verbForms: nil,
                    exampleGerman: "Die Firma übernimmt die Kosten für eine fachliche Weiterbildung.",
                    exampleEnglish: "The company covers the costs for professional further training."
                ),
                "auszeit": WordGlossaryEntry(
                    normalizedKey: "auszeit",
                    surfaceWord: "Auszeit",
                    lemma: "die Auszeit",
                    partOfSpeech: "Noun",
                    englishMeaning: "time off, sabbatical, break",
                    article: "die",
                    pluralForm: "die Auszeiten",
                    verbForms: nil,
                    exampleGerman: "Nach fünf Jahren im Beruf nahm er sich eine dreimonatige Auszeit.",
                    exampleEnglish: "After five years on the job, he took a three-month sabbatical."
                ),
                "überstunden": WordGlossaryEntry(
                    normalizedKey: "überstunden",
                    surfaceWord: "Überstunden",
                    lemma: "die Überstunde",
                    partOfSpeech: "Noun",
                    englishMeaning: "overtime hour",
                    article: "die",
                    pluralForm: "die Überstunden",
                    verbForms: nil,
                    exampleGerman: "Ich möchte meine angesammelten Überstunden im August abbauen.",
                    exampleEnglish: "I would like to use up my accumulated overtime in August."
                )
            ],
            questions: [
                ReadingComprehensionQuestion(
                    id: "cn-q1",
                    prompt: "What does Dr. Krämer praise Elena for?",
                    options: [
                        "Her commitment helped the team stay on schedule ('den Zeitplan einhalten')",
                        "She reduced the department budget by half",
                        "She hired five new software engineers"
                    ],
                    correctIndex: 0,
                    explanation: "Dr. Krämer says 'Ihr Einsatz hat maßgeblich dazu beigetragen, dass wir den Zeitplan einhalten konnten'."
                ),
                ReadingComprehensionQuestion(
                    id: "cn-q2",
                    prompt: "How does Elena plan to cover her two-month break in late summer?",
                    options: [
                        "She has already accumulated overtime hours ('Überstunden angesammelt')",
                        "She wants to resign and reapply in autumn",
                        "She asks for an interest-free loan from the company"
                    ],
                    correctIndex: 0,
                    explanation: "In paragraph 3, Elena explains she already accumulated overtime ('für die ich bereits Überstunden angesammelt habe')."
                )
            ],
            sourceStatus: .bundledOffline
        )
    ]

    // MARK: - Universal Fallback Glossary for Tapped Words

    static let extraWordLookup: [String: WordGlossaryEntry] = [
        "immer": WordGlossaryEntry(
            normalizedKey: "immer",
            surfaceWord: "Immer",
            lemma: "immer",
            partOfSpeech: "Adverb",
            englishMeaning: "always (with comparative: 'immer mehr' = more and more)",
            article: nil,
            pluralForm: nil,
            verbForms: nil,
            exampleGerman: "Immer mehr Menschen fahren mit dem Fahrrad zur Arbeit.",
            exampleEnglish: "More and more people ride their bikes to work."
        ),
        "deutschland": WordGlossaryEntry(
            normalizedKey: "deutschland",
            surfaceWord: "Deutschland",
            lemma: "das Deutschland",
            partOfSpeech: "Proper Noun",
            englishMeaning: "Germany",
            article: "das (used without article unless modified)",
            pluralForm: nil,
            verbForms: nil,
            exampleGerman: "Sie lebt seit fünf Jahren im Süden von Deutschland.",
            exampleEnglish: "She has lived in southern Germany for five years."
        ),
        "arbeiten": WordGlossaryEntry(
            normalizedKey: "arbeiten",
            surfaceWord: "arbeiten",
            lemma: "arbeiten",
            partOfSpeech: "Verb",
            englishMeaning: "to work",
            article: nil,
            pluralForm: nil,
            verbForms: "arbeitet · arbeitete · hat gearbeitet",
            exampleGerman: "Freitags arbeite ich meistens im Homeoffice.",
            exampleEnglish: "On Fridays I usually work from home."
        ),
        "arbeitstag": WordGlossaryEntry(
            normalizedKey: "arbeitstag",
            surfaceWord: "Arbeitstag",
            lemma: "der Arbeitstag",
            partOfSpeech: "Noun",
            englishMeaning: "workday, working day",
            article: "der",
            pluralForm: "die Arbeitstage",
            verbForms: nil,
            exampleGerman: "Nach einem langen Arbeitstag gehe ich gern schwimmen.",
            exampleEnglish: "After a long workday, I like to go swimming."
        ),
        "ergebnis": WordGlossaryEntry(
            normalizedKey: "ergebnis",
            surfaceWord: "Ergebnis",
            lemma: "das Ergebnis",
            partOfSpeech: "Noun",
            englishMeaning: "result, outcome",
            article: "das",
            pluralForm: "die Ergebnisse",
            verbForms: nil,
            exampleGerman: "Wir warten noch auf das Ergebnis der Besprechung.",
            exampleEnglish: "We are still waiting for the result of the meeting."
        ),
        "produktivität": WordGlossaryEntry(
            normalizedKey: "produktivität",
            surfaceWord: "Produktivität",
            lemma: "die Produktivität",
            partOfSpeech: "Noun",
            englishMeaning: "productivity",
            article: "die",
            pluralForm: "no plural",
            verbForms: nil,
            exampleGerman: "Kurze Pausen steigern die Produktivität am Nachmittag.",
            exampleEnglish: "Short breaks boost productivity in the afternoon."
        ),
        "heizung": WordGlossaryEntry(
            normalizedKey: "heizung",
            surfaceWord: "Heizung",
            lemma: "die Heizung",
            partOfSpeech: "Noun",
            englishMeaning: "heating system, heater",
            article: "die",
            pluralForm: "die Heizungen",
            verbForms: nil,
            exampleGerman: "Im Oktober schalten wir die Heizung zum ersten Mal ein.",
            exampleEnglish: "In October we turn on the heating for the first time."
        ),
        "handwerker": WordGlossaryEntry(
            normalizedKey: "handwerker",
            surfaceWord: "Handwerker",
            lemma: "der Handwerker",
            partOfSpeech: "Noun",
            englishMeaning: "craftsman, technician, repairperson",
            article: "der",
            pluralForm: "die Handwerker",
            verbForms: nil,
            exampleGerman: "Der Handwerker hat das Fenster in einer Stunde repariert.",
            exampleEnglish: "The technician repaired the window in an hour."
        ),
        "nachtzug": WordGlossaryEntry(
            normalizedKey: "nachtzug",
            surfaceWord: "Nachtzug",
            lemma: "der Nachtzug",
            partOfSpeech: "Noun",
            englishMeaning: "night train, sleeper train",
            article: "der",
            pluralForm: "die Nachtzüge",
            verbForms: nil,
            exampleGerman: "Der Nachtzug verbindet München direkt mit Rom.",
            exampleEnglish: "The night train connects Munich directly with Rome."
        ),
        "verspätung": WordGlossaryEntry(
            normalizedKey: "verspätung",
            surfaceWord: "Verspätung",
            lemma: "die Verspätung",
            partOfSpeech: "Noun",
            englishMeaning: "delay, lateness",
            article: "die",
            pluralForm: "die Verspätungen",
            verbForms: nil,
            exampleGerman: "Der ICE hat heute etwa fünfzehn Minuten Verspätung.",
            exampleEnglish: "The ICE high-speed train is delayed by about fifteen minutes today."
        ),
        "konferenz": WordGlossaryEntry(
            normalizedKey: "konferenz",
            surfaceWord: "Konferenz",
            lemma: "die Konferenz",
            partOfSpeech: "Noun",
            englishMeaning: "conference, meeting",
            article: "die",
            pluralForm: "die Konferenzen",
            verbForms: nil,
            exampleGerman: "Über dreihundert Fachleute nahmen an der Konferenz teil.",
            exampleEnglish: "Over three hundred specialists took part in the conference."
        )
    ]

    // MARK: - 2. Expanded Core Vocabulary Items (28 Core + 5 in JSON Seed = 33 in SQLite)

    static let vocabularyItems: [VocabularyItem] = [
        // Topic 1: Work & Career
        VocabularyItem(
            id: "voc-work-1",
            germanTerm: "die Vereinbarung",
            englishMeaning: "agreement, arrangement",
            level: .b1,
            topic: .work,
            partOfSpeech: .noun,
            article: "die",
            pluralForm: "die Vereinbarungen",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "Often used with 'treffen': eine Vereinbarung treffen (to reach an agreement)",
            exampleGerman: "Wir haben eine schriftliche Vereinbarung über das Homeoffice getroffen.",
            exampleEnglish: "We reached a written agreement regarding working from home.",
            phoneticHint: "fer-AIN-bah-roong"
        ),
        VocabularyItem(
            id: "voc-work-2",
            germanTerm: "berücksichtigen",
            englishMeaning: "to take into account, consider",
            level: .b2,
            topic: .work,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "berücksichtigen",
            commonVerbForms: "berücksichtigt · berücksichtigte · hat berücksichtigt",
            grammarNote: "Inseparable transitive verb (+ Akkusativ)",
            exampleGerman: "Bei der Planung müssen wir die Wünsche des Kunden berücksichtigen.",
            exampleEnglish: "During planning we must take the client's wishes into account.",
            phoneticHint: "beh-RÜCK-zikh-ti-gen"
        ),
        VocabularyItem(
            id: "voc-work-3",
            germanTerm: "der Feierabend",
            englishMeaning: "end of the workday, evening off-work time",
            level: .b1,
            topic: .work,
            partOfSpeech: .noun,
            article: "der",
            pluralForm: "die Feierabende",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "Collocation: Feierabend machen (to call it a day / finish work)",
            exampleGerman: "Nach einem stressigen Projekt freue ich mich auf den Feierabend.",
            exampleEnglish: "After a stressful project, I look forward to the evening after work.",
            phoneticHint: "FAI-er-ah-bent"
        ),
        VocabularyItem(
            id: "voc-work-4",
            germanTerm: "verschieben",
            englishMeaning: "to postpone, reschedule, move",
            level: .b1,
            topic: .work,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "verschieben",
            commonVerbForms: "verschiebt · verschob · hat verschoben",
            grammarNote: "verschieben auf (+ Akkusativ) = to postpone until",
            exampleGerman: "Können wir die Besprechung auf nächsten Dienstag verschieben?",
            exampleEnglish: "Can we postpone the meeting until next Tuesday?",
            phoneticHint: "fer-SHEE-ben"
        ),
        VocabularyItem(
            id: "voc-work-5",
            germanTerm: "die Frist",
            englishMeaning: "deadline, time limit, notice period",
            level: .b2,
            topic: .work,
            partOfSpeech: .noun,
            article: "die",
            pluralForm: "die Fristen",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "eine Frist einhalten / verlängern (to meet / extend a deadline)",
            exampleGerman: "Bitte reichen Sie alle Unterlagen innerhalb der angegebenen Frist ein.",
            exampleEnglish: "Please submit all documents within the specified deadline.",
            phoneticHint: "FRIST"
        ),
        VocabularyItem(
            id: "voc-work-6",
            germanTerm: "sich bewerben um",
            englishMeaning: "to apply for (a job, scholarship, position)",
            level: .b1,
            topic: .work,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "sich bewerben um",
            commonVerbForms: "bewirbt sich · bewarb sich · hat sich beworben",
            grammarNote: "Reflexive verb + um (+ Akkusativ) for the position, bei (+ Dativ) for the company",
            exampleGerman: "Er hat sich letzte Woche um eine Stelle als Projektleiter beworben.",
            exampleEnglish: "Last week he applied for a position as a project manager.",
            phoneticHint: "beh-VER-ben oom"
        ),

        // Topic 2: Travel & Mobility
        VocabularyItem(
            id: "voc-travel-1",
            germanTerm: "der Anschlusszug",
            englishMeaning: "connecting train",
            level: .b1,
            topic: .travel,
            partOfSpeech: .noun,
            article: "der",
            pluralForm: "die Anschlusszüge",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "den Anschlusszug erreichen / verpassen (to catch / miss the connecting train)",
            exampleGerman: "Wegen der Verspätung haben wir unseren Anschlusszug in Mannheim verpasst.",
            exampleEnglish: "Because of the delay, we missed our connecting train in Mannheim.",
            phoneticHint: "AN-shloos-tsook"
        ),
        VocabularyItem(
            id: "voc-travel-2",
            germanTerm: "umbuchen",
            englishMeaning: "to rebook, change a reservation",
            level: .b1,
            topic: .travel,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "umbuchen",
            commonVerbForms: "bucht um · buchte um · hat umgebucht",
            grammarNote: "Separable prefix 'um-'",
            exampleGerman: "Zum Glück konnte ich mein Ticket kostenlos auf einen späteren Flug umbuchen.",
            exampleEnglish: "Fortunately, I was able to rebook my ticket onto a later flight free of charge.",
            phoneticHint: "OOM-boo-khen"
        ),
        VocabularyItem(
            id: "voc-travel-3",
            germanTerm: "die Unterkunft",
            englishMeaning: "accommodation, lodging",
            level: .b1,
            topic: .travel,
            partOfSpeech: .noun,
            article: "die",
            pluralForm: "die Unterkünfte",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "Includes hotels, hostels, and vacation apartments",
            exampleGerman: "Wir suchen noch eine bezahlbare Unterkunft in der Nähe vom Bahnhof.",
            exampleEnglish: "We are still looking for affordable accommodation near the train station.",
            phoneticHint: "OON-ter-koonft"
        ),
        VocabularyItem(
            id: "voc-travel-4",
            germanTerm: "sich zurechtfinden",
            englishMeaning: "to find one's way around, orient oneself",
            level: .b2,
            topic: .travel,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "sich zurechtfinden",
            commonVerbForms: "findet sich zurecht · fand sich zurecht · hat sich zurechtgefunden",
            grammarNote: "Reflexive separable verb (+ in + Dativ)",
            exampleGerman: "In einer fremden Stadt finde ich mich dank des Stadtplans schnell zurecht.",
            exampleEnglish: "In an unfamiliar city, I quickly find my way around thanks to the map.",
            phoneticHint: "tsoo-REKHT-fin-den"
        ),
        VocabularyItem(
            id: "voc-travel-5",
            germanTerm: "pendeln",
            englishMeaning: "to commute regularly between home and work",
            level: .b1,
            topic: .travel,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "pendeln",
            commonVerbForms: "pendelt · pendelte · ist/hat gependelt",
            grammarNote: "Noun: der Pendler / die Pendlerin (commuter)",
            exampleGerman: "Viele Angestellte pendeln täglich mit der Regionalbahn zwischen Augsburg und München.",
            exampleEnglish: "Many employees commute daily by regional train between Augsburg and Munich.",
            phoneticHint: "PEN-deln"
        ),

        // Topic 3: Health & Well-Being
        VocabularyItem(
            id: "voc-health-1",
            germanTerm: "die Überweisung",
            englishMeaning: "medical referral (or bank transfer)",
            level: .b1,
            topic: .health,
            partOfSpeech: .noun,
            article: "die",
            pluralForm: "die Überweisungen",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "In healthcare: referral from a Hausarzt to a Facharzt",
            exampleGerman: "Für den Termin beim Hautarzt brauche ich eine Überweisung von meiner Hausärztin.",
            exampleEnglish: "For the dermatologist appointment, I need a referral from my family doctor.",
            phoneticHint: "ü-ber-VAI-zoong"
        ),
        VocabularyItem(
            id: "voc-health-2",
            germanTerm: "vorbeugen",
            englishMeaning: "to prevent, guard against",
            level: .b2,
            topic: .health,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "vorbeugen",
            commonVerbForms: "beugt vor · beugte vor · hat vorgebeugt",
            grammarNote: "Separable verb that takes the Dative case (+ Dativ)",
            exampleGerman: "Regelmäßige Bewegung beugt Rückenschmerzen wirksam vor.",
            exampleEnglish: "Regular exercise effectively prevents back pain.",
            phoneticHint: "FOR-boy-gen"
        ),
        VocabularyItem(
            id: "voc-health-3",
            germanTerm: "die Nebenwirkung",
            englishMeaning: "side effect",
            level: .b2,
            topic: .health,
            partOfSpeech: .noun,
            article: "die",
            pluralForm: "die Nebenwirkungen",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "Commonly seen on medication leaflets (Packungsbeilage)",
            exampleGerman: "Dieses Medikament verursacht nur selten ernsthafte Nebenwirkungen.",
            exampleEnglish: "This medication rarely causes serious side effects.",
            phoneticHint: "NAY-ben-veer-koong"
        ),
        VocabularyItem(
            id: "voc-health-4",
            germanTerm: "sich erholen",
            englishMeaning: "to recover, rest, recuperate",
            level: .b1,
            topic: .health,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "sich erholen",
            commonVerbForms: "erholt sich · erholte sich · hat sich erholt",
            grammarNote: "sich erholen von (+ Dativ) = to recover from",
            exampleGerman: "Nach der Grippe hat es zwei Wochen gedauert, bis ich mich völlig erholt hatte.",
            exampleEnglish: "After the flu, it took two weeks until I had completely recovered.",
            phoneticHint: "er-HOH-len"
        ),
        VocabularyItem(
            id: "voc-health-5",
            germanTerm: "die Krankenkasse",
            englishMeaning: "health insurance provider / fund",
            level: .b1,
            topic: .health,
            partOfSpeech: .noun,
            article: "die",
            pluralForm: "die Krankenkassen",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "gesetzliche / private Krankenkasse (public / private health insurance)",
            exampleGerman: "Die gesetzliche Krankenkasse übernimmt die Kosten für die Vorsorgeuntersuchung.",
            exampleEnglish: "Public health insurance covers the costs of the preventive check-up.",
            phoneticHint: "KRAN-ken-kas-seh"
        ),

        // Topic 4: Relationships & Social
        VocabularyItem(
            id: "voc-rel-1",
            germanTerm: "sich verlassen auf",
            englishMeaning: "to rely on, count on someone",
            level: .b1,
            topic: .relationships,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "sich verlassen auf",
            commonVerbForms: "verlässt sich · verließ sich · hat sich verlassen",
            grammarNote: "Always takes 'auf' + Akkusativ",
            exampleGerman: "In schwierigen Zeiten kann ich mich voll und ganz auf meine besten Freunde verlassen.",
            exampleEnglish: "In difficult times, I can rely completely on my best friends.",
            phoneticHint: "fer-LAS-sen owf"
        ),
        VocabularyItem(
            id: "voc-rel-2",
            germanTerm: "das Missverständnis",
            englishMeaning: "misunderstanding",
            level: .b1,
            topic: .relationships,
            partOfSpeech: .noun,
            article: "das",
            pluralForm: "die Missverständnisse",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "ein Missverständnis aufklären (to clear up a misunderstanding)",
            exampleGerman: "Durch ein offenes Gespräch konnten wir das Missverständnis schnell aufklären.",
            exampleEnglish: "Through an open conversation, we were able to clear up the misunderstanding quickly.",
            phoneticHint: "MIS-fer-shtent-nis"
        ),
        VocabularyItem(
            id: "voc-rel-3",
            germanTerm: "rücksichtsvoll",
            englishMeaning: "considerate, thoughtful",
            level: .b2,
            topic: .relationships,
            partOfSpeech: .adjective,
            article: nil,
            pluralForm: nil,
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "Opposite: rücksichtslos (inconsiderate / reckless)",
            exampleGerman: "In einer Wohngemeinschaft ist ein rücksichtsvoller Umgang miteinander besonders wichtig.",
            exampleEnglish: "In a shared apartment, treating one another considerately is especially important.",
            phoneticHint: "RÜCK-zikhts-fol"
        ),
        VocabularyItem(
            id: "voc-rel-4",
            germanTerm: "der Kompromiss",
            englishMeaning: "compromise",
            level: .b1,
            topic: .relationships,
            partOfSpeech: .noun,
            article: "der",
            pluralForm: "die Kompromisse",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "einen Kompromiss schließen / eingehen (to reach / make a compromise)",
            exampleGerman: "Nach einer längeren Diskussion haben wir einen fairen Kompromiss gefunden.",
            exampleEnglish: "After a lengthy discussion, we found a fair compromise.",
            phoneticHint: "kom-pro-MIS"
        ),
        VocabularyItem(
            id: "voc-rel-5",
            germanTerm: "unterstützen",
            englishMeaning: "to support, assist, back up",
            level: .b1,
            topic: .relationships,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "unterstützen",
            commonVerbForms: "unterstützt · unterstützte · hat unterstützt",
            grammarNote: "Inseparable verb (stress on -stütz-); + Akkusativ + bei (+ Dativ)",
            exampleGerman: "Meine Nachbarn haben mich beim Umzug tatkräftig unterstützt.",
            exampleEnglish: "My neighbors actively supported me during the move.",
            phoneticHint: "oon-ter-SHTÜT-tsen"
        ),

        // Topic 5: Daily Life & Housing
        VocabularyItem(
            id: "voc-daily-1",
            germanTerm: "die Nebenkosten",
            englishMeaning: "utility costs, additional rental charges",
            level: .b1,
            topic: .dailyLife,
            partOfSpeech: .noun,
            article: "die (Plural)",
            pluralForm: "die Nebenkosten",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "Used almost exclusively in plural; part of Warmmiete",
            exampleGerman: "In der monatlichen Miete sind die Nebenkosten für Wasser und Heizung bereits enthalten.",
            exampleEnglish: "Utility costs for water and heating are already included in the monthly rent.",
            phoneticHint: "NAY-ben-kos-ten"
        ),
        VocabularyItem(
            id: "voc-daily-2",
            germanTerm: "erledigen",
            englishMeaning: "to take care of, run errands, finish a task",
            level: .b1,
            topic: .dailyLife,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "erledigen",
            commonVerbForms: "erledigt · erledigte · hat erledigt",
            grammarNote: "Einkäufe erledigen (to do the shopping)",
            exampleGerman: "Ich muss vor dem Wochenende noch einige Behördengänge erledigen.",
            exampleEnglish: "I still have to take care of a few administrative errands before the weekend.",
            phoneticHint: "er-LAY-di-gen"
        ),
        VocabularyItem(
            id: "voc-daily-3",
            germanTerm: "Bescheid sagen",
            englishMeaning: "to let someone know, inform",
            level: .b1,
            topic: .dailyLife,
            partOfSpeech: .phrase,
            article: nil,
            pluralForm: nil,
            infinitive: "Bescheid sagen",
            commonVerbForms: "sagt Bescheid · sagte Bescheid · hat Bescheid gesagt",
            grammarNote: "Takes Dative person: jemandem Bescheid sagen",
            exampleGerman: "Sag mir bitte rechtzeitig Bescheid, falls du heute später nach Hause kommst.",
            exampleEnglish: "Please let me know in time if you are coming home later today.",
            phoneticHint: "beh-SHAIT zah-gen"
        ),
        VocabularyItem(
            id: "voc-daily-4",
            germanTerm: "der Mietvertrag",
            englishMeaning: "rental contract, lease agreement",
            level: .b1,
            topic: .dailyLife,
            partOfSpeech: .noun,
            article: "der",
            pluralForm: "die Mietverträge",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "den Mietvertrag unterschreiben / kündigen (to sign / terminate the lease)",
            exampleGerman: "Bevor du den Mietvertrag unterschreibst, solltest du die Kündigungsfrist prüfen.",
            exampleEnglish: "Before you sign the lease agreement, you should check the notice period.",
            phoneticHint: "MEET-fer-trahk"
        ),
        VocabularyItem(
            id: "voc-daily-5",
            germanTerm: "kündigen",
            englishMeaning: "to cancel a contract, resign, give notice",
            level: .b1,
            topic: .dailyLife,
            partOfSpeech: .verb,
            article: nil,
            pluralForm: nil,
            infinitive: "kündigen",
            commonVerbForms: "kündigt · kündigte · hat gekündigt",
            grammarNote: "Noun: die Kündigung (cancellation / resignation)",
            exampleGerman: "Ich habe mein altes Fitnessstudio-Abo fristgerecht zum Monatsende gekündigt.",
            exampleEnglish: "I canceled my old gym subscription on time for the end of the month.",
            phoneticHint: "KÜN-di-gen"
        ),
        VocabularyItem(
            id: "voc-daily-6",
            germanTerm: "in Kauf nehmen",
            englishMeaning: "to accept a disadvantage, put up with",
            level: .b2,
            topic: .dailyLife,
            partOfSpeech: .phrase,
            article: nil,
            pluralForm: nil,
            infinitive: "in Kauf nehmen",
            commonVerbForms: "nimmt in Kauf · nahm in Kauf · hat in Kauf genommen",
            grammarNote: "B2 Nomen-Verb-Verbindung (+ Akkusativ)",
            exampleGerman: "Für eine ruhige Wohnung im Grünen nimmt sie einen längeren Arbeitsweg gern in Kauf.",
            exampleEnglish: "For a quiet apartment in a green area, she gladly accepts a longer commute.",
            phoneticHint: "in KOWF nay-men"
        ),
        VocabularyItem(
            id: "voc-daily-7",
            germanTerm: "die Kaution",
            englishMeaning: "security deposit (for an apartment or rental)",
            level: .b1,
            topic: .dailyLife,
            partOfSpeech: .noun,
            article: "die",
            pluralForm: "die Kautionen",
            infinitive: nil,
            commonVerbForms: nil,
            grammarNote: "Usually up to three months' cold rent (drei Monatskaltmieten)",
            exampleGerman: "Nach dem Auszug hat uns der Vermieter die volle Kaution zurücküberwiesen.",
            exampleEnglish: "After we moved out, the landlord transferred the full security deposit back to us.",
            phoneticHint: "kow-TSYOHN"
        )
    ]

    // MARK: - 3. Listening Tracks (5 Multi-Segment B1–B2 Audio Clips, Conversations & Announcements)

    static let listeningTracks: [ListeningTrack] = [
        // Track 1: B1 Public Announcement
        ListeningTrack(
            id: "listen-b1-bahn-announcement",
            titleGerman: "Durchsage am Hauptbahnhof: Gleiswechsel",
            titleEnglish: "Station Announcement: Platform Change",
            level: .b1,
            format: .announcement,
            durationLabel: "0:48",
            estimatedMinutes: 3,
            situationContext: "You are waiting at Frankfurt Central Station for the ICE train to Hamburg when a loudspeaker announcement plays.",
            segments: [
                TranscriptSegment(
                    id: "seg-1",
                    speaker: "Ansage",
                    timestampLabel: "0:00",
                    germanText: "Achtung an Gleis 7: Eine wichtige Information für die Fahrgäste des ICE 672 nach Hamburg Hauptbahnhof über Kassel-Wilhelmshöhe und Hannover, planmäßige Abfahrt 14 Uhr 22.",
                    englishTranslation: "Attention at Platform 7: Important information for passengers of ICE 672 to Hamburg Central Station via Kassel-Wilhelmshöhe and Hanover, scheduled departure 14:22."
                ),
                TranscriptSegment(
                    id: "seg-2",
                    speaker: "Ansage",
                    timestampLabel: "0:18",
                    germanText: "Dieser Zug fährt heute abweichend von Gleis 9 gegenüber ab. Grund dafür ist eine kurzfristige Reparatur an einem vorausfahrenden Zug.",
                    englishTranslation: "Today this train is departing instead from Platform 9 directly across. The reason is a short-notice repair on a train ahead."
                ),
                TranscriptSegment(
                    id: "seg-3",
                    speaker: "Ansage",
                    timestampLabel: "0:34",
                    germanText: "Bitte beachten Sie außerdem, dass der Zug heute in umgekehrter Wagenreihung verkehrt. Die Wagen der ersten Klasse befinden sich am Zugende in den Sektoren D und E.",
                    englishTranslation: "Please also note that the train is operating in reverse coach order today. First-class coaches are located at the rear of the train in sectors D and E."
                )
            ],
            questions: [
                ListeningQuestion(
                    id: "lq-1",
                    kind: .mainIdea,
                    prompt: "What is the main announcement for passengers taking ICE 672?",
                    sentenceWithBlank: nil,
                    options: [
                        "The train is departing from Platform 9 instead of Platform 7 and has reversed coach order",
                        "The train to Hamburg has been canceled and replaced by a bus",
                        "The train will skip the stop in Hanover today"
                    ],
                    correctAnswer: "The train is departing from Platform 9 instead of Platform 7 and has reversed coach order",
                    explanation: "The announcement informs passengers of a platform change ('abweichend von Gleis 9 gegenüber') and reversed coach order ('in umgekehrter Wagenreihung')."
                ),
                ListeningQuestion(
                    id: "lq-2",
                    kind: .fillInBlank,
                    prompt: "Fill in the missing word from the station announcement:",
                    sentenceWithBlank: "Dieser Zug fährt heute ______ von Gleis 9 gegenüber ab.",
                    options: ["abweichend", "ausnahmslos", "rückwärts", "pünktlich"],
                    correctAnswer: "abweichend",
                    explanation: "'Abweichend von' is standard German rail vocabulary meaning 'differing from the schedule / instead from'."
                )
            ],
            sourceStatus: .bundledOffline
        ),

        // Track 2: B1 Conversation
        ListeningTrack(
            id: "listen-b1-doctor-reception",
            titleGerman: "In der Arztpraxis: Termin verschieben",
            titleEnglish: "At the Doctor's Office: Rescheduling an Appointment",
            level: .b1,
            format: .conversation,
            durationLabel: "1:05",
            estimatedMinutes: 4,
            situationContext: "Lukas calls a medical practice because an urgent work trip prevents him from keeping his Thursday check-up.",
            segments: [
                TranscriptSegment(
                    id: "doc-1",
                    speaker: "Praxis",
                    timestampLabel: "0:00",
                    germanText: "Gemeinschaftspraxis Doktor Weber und Doktor Albers, mein Name ist Scholz, was kann ich für Sie tun?",
                    englishTranslation: "Joint practice of Dr. Weber and Dr. Albers, my name is Scholz, what can I do for you?"
                ),
                TranscriptSegment(
                    id: "doc-2",
                    speaker: "Lukas",
                    timestampLabel: "0:09",
                    germanText: "Guten Tag, Frau Scholz. Hier spricht Lukas Brenner. Ich habe eigentlich am kommenden Donnerstag um 10 Uhr einen Termin zur Blutabnahme, aber ich muss kurzfristig beruflich nach München reisen.",
                    englishTranslation: "Good day, Ms. Scholz. This is Lukas Brenner speaking. I actually have an appointment for a blood test this coming Thursday at 10 a.m., but I have to travel to Munich for work on short notice."
                ),
                TranscriptSegment(
                    id: "doc-3",
                    speaker: "Praxis",
                    timestampLabel: "0:26",
                    germanText: "Kein Problem, Herr Brenner. Für die Blutabnahme müssen Sie allerdings morgens nüchtern erscheinen. Passt es Ihnen nächste Woche Dienstag um 8 Uhr 15?",
                    englishTranslation: "No problem, Mr. Brenner. However, for the blood draw you must arrive fasting in the morning. Does next Tuesday at 8:15 a.m. suit you?"
                ),
                TranscriptSegment(
                    id: "doc-4",
                    speaker: "Lukas",
                    timestampLabel: "0:42",
                    germanText: "Ja, Dienstag um 8 Uhr 15 passt mir ausgezeichnet. Vielen Dank für Ihre Hilfe und bis nächste Woche!",
                    englishTranslation: "Yes, Tuesday at 8:15 a.m. suits me very well. Thank you very much for your help and see you next week!"
                )
            ],
            questions: [
                ListeningQuestion(
                    id: "doc-q1",
                    kind: .mainIdea,
                    prompt: "What important instruction does Ms. Scholz give Lukas for his new Tuesday appointment?",
                    sentenceWithBlank: nil,
                    options: [
                        "He must arrive on an empty stomach ('nüchtern') in the morning",
                        "He must bring a paper referral from a hospital",
                        "He needs to pay a rescheduling fee at reception"
                    ],
                    correctAnswer: "He must arrive on an empty stomach ('nüchtern') in the morning",
                    explanation: "In medical contexts, 'nüchtern erscheinen' means arriving without having eaten or drunk anything (other than water) before a blood test."
                ),
                ListeningQuestion(
                    id: "doc-q2",
                    kind: .fillInBlank,
                    prompt: "Complete the sentence from the dialogue:",
                    sentenceWithBlank: "Für die Blutabnahme müssen Sie allerdings morgens ______ erscheinen.",
                    options: ["nüchtern", "pünktlich", "schriftlich", "dringend"],
                    correctAnswer: "nüchtern",
                    explanation: "'Nüchtern' means fasting (on an empty stomach) in a medical context, or sober in everyday contexts."
                )
            ],
            sourceStatus: .bundledOffline
        ),

        // Track 3: NEW B1 Apartment Viewing Conversation
        ListeningTrack(
            id: "listen-b1-apartment-viewing",
            titleGerman: "Wohnungsbesichtigung: Nebenkosten und Einzugstermin",
            titleEnglish: "Apartment Viewing: Utility Costs and Move-In Date",
            level: .b1,
            format: .conversation,
            durationLabel: "1:10",
            estimatedMinutes: 4,
            situationContext: "During an apartment viewing in Cologne, a prospective tenant asks the landlady about heating costs and the earliest move-in date.",
            segments: [
                TranscriptSegment(
                    id: "apt-1",
                    speaker: "Interessentin (Maya)",
                    timestampLabel: "0:00",
                    germanText: "Die helle Küche mit dem Balkon gefällt mir sehr gut. Könnten Sie mir noch sagen, was in den monatlichen Nebenkosten von 180 Euro alles enthalten ist?",
                    englishTranslation: "I really like the bright kitchen with the balcony. Could you also tell me what is included in the monthly utility costs of 180 euros?"
                ),
                TranscriptSegment(
                    id: "apt-2",
                    speaker: "Vermieterin (Frau Beck)",
                    timestampLabel: "0:16",
                    germanText: "Darin sind Heizung, Wasser, Müllabfuhr und die Treppenhausreinigung enthalten. Nur um Strom und Internet müssen Sie sich selbst kümmern.",
                    englishTranslation: "Heating, water, waste collection, and stairwell cleaning are included in that. You only need to arrange electricity and internet yourself."
                ),
                TranscriptSegment(
                    id: "apt-3",
                    speaker: "Interessentin (Maya)",
                    timestampLabel: "0:34",
                    germanText: "Verstehe. Und ab wann wäre die Wohnung bezugsfrei? Da mein aktueller Mietvertrag Ende Mai ausläuft, würde ich am liebsten schon zum ersten Juni einziehen.",
                    englishTranslation: "I see. And starting when would the apartment be ready for move-in? Since my current lease expires at the end of May, I would ideally like to move in on June 1st."
                )
            ],
            questions: [
                ListeningQuestion(
                    id: "apt-q1",
                    kind: .mainIdea,
                    prompt: "Which expenses are NOT included in the 180-euro monthly Nebenkosten?",
                    sentenceWithBlank: nil,
                    options: [
                        "Electricity and internet ('Strom und Internet')",
                        "Water and stairwell cleaning",
                        "Heating and garbage collection"
                    ],
                    correctAnswer: "Electricity and internet ('Strom und Internet')",
                    explanation: "Frau Beck specifies: 'Nur um Strom und Internet müssen Sie sich selbst kümmern' (Typical in German rental contracts)."
                ),
                ListeningQuestion(
                    id: "apt-q2",
                    kind: .fillInBlank,
                    prompt: "Fill in the German adjective meaning 'ready for occupancy / vacant':",
                    sentenceWithBlank: "Und ab wann wäre die Wohnung ______?",
                    options: ["bezugsfrei", "kostenlos", "möbliert", "gekündigt"],
                    correctAnswer: "bezugsfrei",
                    explanation: "'Bezugsfrei' is the standard real-estate term meaning ready to move into."
                )
            ],
            sourceStatus: .bundledOffline
        ),

        // Track 4: B2 Workplace Discussion
        ListeningTrack(
            id: "listen-b2-hybrid-meeting",
            titleGerman: "Teammeeting: Neue Regeln für hybrides Arbeiten",
            titleEnglish: "Team Meeting: New Rules for Hybrid Work",
            level: .b2,
            format: .audioClip,
            durationLabel: "1:20",
            estimatedMinutes: 5,
            situationContext: "A project lead and a team member discuss balancing remote deep-work days with in-person collaboration.",
            segments: [
                TranscriptSegment(
                    id: "hyb-1",
                    speaker: "Miriam (Teamleiterin)",
                    timestampLabel: "0:00",
                    germanText: "In den letzten Monaten hat sich gezeigt, dass viele von uns im Homeoffice zwar konzentrierter an Einzelaufgaben arbeiten, der spontane Austausch im Team jedoch zu kurz kommt.",
                    englishTranslation: "In recent months it has become clear that while many of us work with greater focus on individual tasks from home, spontaneous exchange within the team falls short."
                ),
                TranscriptSegment(
                    id: "hyb-2",
                    speaker: "Jonas",
                    timestampLabel: "0:19",
                    germanText: "Das sehe ich ähnlich. Allerdings bringt es wenig, wenn wir ins Büro pendeln und dort trotzdem den ganzen Tag nur in Videokonferenzen sitzen.",
                    englishTranslation: "I see it similarly. However, it makes little sense if we commute into the office and still sit in video conferences there all day long."
                ),
                TranscriptSegment(
                    id: "hyb-3",
                    speaker: "Miriam (Teamleiterin)",
                    timestampLabel: "0:36",
                    germanText: "Genau deshalb schlage ich vor, dass wir den Mittwoch als gemeinsamen Präsenztag festlegen und an diesem Tag externe Online-Meetings auf ein Minimum beschränken.",
                    englishTranslation: "That is precisely why I propose that we designate Wednesday as a shared in-office day and restrict external online meetings to a minimum on that day."
                )
            ],
            questions: [
                ListeningQuestion(
                    id: "hyb-q1",
                    kind: .mainIdea,
                    prompt: "What compromise does Miriam propose to make office days worthwhile?",
                    sentenceWithBlank: nil,
                    options: [
                        "Making Wednesday a shared in-office day while keeping external video calls to a minimum",
                        "Requiring everyone to work in the office five days a week starting next month",
                        "Eliminating all team meetings and communicating only via email"
                    ],
                    correctAnswer: "Making Wednesday a shared in-office day while keeping external video calls to a minimum",
                    explanation: "Miriam addresses Jonas's concern by proposing Wednesday as a 'Präsenztag' (in-office day) with minimal external online meetings."
                ),
                ListeningQuestion(
                    id: "hyb-q2",
                    kind: .fillInBlank,
                    prompt: "Fill in the missing B2 expression from Miriam's opening remark:",
                    sentenceWithBlank: "...der spontane Austausch im Team jedoch zu ______ kommt.",
                    options: ["kurz", "spät", "wenig", "selten"],
                    correctAnswer: "kurz",
                    explanation: "The idiom 'zu kurz kommen' means to be neglected, fall short, or not receive enough attention."
                )
            ],
            sourceStatus: .bundledOffline
        ),

        // Track 5: NEW B2 Radio Commentary Clip
        ListeningTrack(
            id: "listen-b2-radio-carfree-city",
            titleGerman: "Radiokommentar: Autofreie Innenstädte im Alltagstest",
            titleEnglish: "Radio Commentary: Car-Free City Centers in Everyday Testing",
            level: .b2,
            format: .audioClip,
            durationLabel: "1:15",
            estimatedMinutes: 5,
            situationContext: "A German public-radio journalist reports on how pedestrian zones affect local retailers and cafés after one year.",
            segments: [
                TranscriptSegment(
                    id: "rad-1",
                    speaker: "Moderatorin",
                    timestampLabel: "0:00",
                    germanText: "Als die Stadtverwaltung vor einem Jahr beschloss, die zentrale Einkaufsstraße für den privaten Autoverkehr zu sperren, fiel die Kritik des Einzelhandels zunächst heftig aus.",
                    englishTranslation: "When the city administration decided a year ago to close the central shopping street to private car traffic, criticism from retailers was initially fierce."
                ),
                TranscriptSegment(
                    id: "rad-2",
                    speaker: "Moderatorin",
                    timestampLabel: "0:22",
                    germanText: "Viele Ladenbesitzer befürchteten erhebliche Umsatzeinbußen, falls Kunden nicht mehr direkt vor dem Geschäft parken könnten. Doch eine aktuelle Auswertung zeichnet ein anderes Bild.",
                    englishTranslation: "Many shop owners feared significant revenue losses if customers could no longer park directly in front of the store. Yet a recent evaluation paints a different picture."
                ),
                TranscriptSegment(
                    id: "rad-3",
                    speaker: "Moderatorin",
                    timestampLabel: "0:43",
                    germanText: "Dank breiterer Radwege, neuer Grünflächen und Außengastronomie verweilen Besucher heute deutlich länger in der Innenstadt – wovon vor allem Cafés und kleinere Fachgeschäfte profitieren.",
                    englishTranslation: "Thanks to wider bike lanes, new green spaces, and outdoor dining, visitors now linger significantly longer in the city center—from which cafés and smaller specialty shops in particular benefit."
                )
            ],
            questions: [
                ListeningQuestion(
                    id: "rad-q1",
                    kind: .mainIdea,
                    prompt: "How did the car-free shopping street perform after one year compared to retailers' initial fears?",
                    sentenceWithBlank: nil,
                    options: [
                        "Visitors stay longer in the city center, benefiting cafés and specialty shops",
                        "Most shops had to close because delivery trucks were banned",
                        "The city reversed the policy after three months"
                    ],
                    correctAnswer: "Visitors stay longer in the city center, benefiting cafés and specialty shops",
                    explanation: "Segment 3 explains that visitors linger longer ('verweilen Besucher heute deutlich länger'), benefiting cafés and smaller specialty stores."
                ),
                ListeningQuestion(
                    id: "rad-q2",
                    kind: .fillInBlank,
                    prompt: "Complete the B2 compound noun meaning 'revenue losses':",
                    sentenceWithBlank: "Viele Ladenbesitzer befürchteten erhebliche ______.",
                    options: ["Umsatzeinbußen", "Wagenreihungen", "Krankmeldungen", "Überweisungen"],
                    correctAnswer: "Umsatzeinbußen",
                    explanation: "'Die Umsatzeinbuße' (plural: Umsatzeinbußen) combines 'der Umsatz' (revenue/turnover) + 'die Einbuße' (loss/drop)."
                )
            ],
            sourceStatus: .bundledOffline
        )
    ]

    // MARK: - 4. Quizzes & Weekly Progress Test (4 Complete Decks)

    static let quizDecks: [QuizDeck] = [
        // Deck 1: B1 Grammar & Connectors Quiz
        QuizDeck(
            id: "quiz-b1-grammar-connectors",
            title: "B1 Grammar: Clauses & Connectors",
            subtitle: "Master 'obwohl', 'trotzdem', relative pronouns, and reflexive verbs.",
            level: .b1,
            primarySkill: .grammar,
            isWeeklyProgressTest: false,
            estimatedMinutes: 4,
            questions: [
                QuizQuestion(
                    id: "qg-1",
                    skill: .grammar,
                    level: .b1,
                    type: .multipleChoice,
                    prompt: "Choose the correct connector to complete the sentence:",
                    contextGerman: "______ es stark geregnet hat, sind wir mit dem Fahrrad zum Bahnhof gefahren.",
                    options: ["Obwohl", "Trotzdem", "Wegen", "Deshalb"],
                    correctOption: "Obwohl",
                    optionExplanations: [
                        "Obwohl": "Correct! 'Obwohl' (although) introduces a subordinate clause (Nebensatz) where the conjugated verb ('hat') moves to the very end.",
                        "Trotzdem": "Incorrect: 'Trotzdem' (nevertheless) is a main-clause adverb and requires the conjugated verb immediately after it (e.g., 'Trotzdem sind wir...').",
                        "Wegen": "Incorrect: 'Wegen' (because of) is a preposition that requires a noun phrase in the Genitive or Dative case, not a full verb clause.",
                        "Deshalb": "Incorrect: 'Deshalb' (therefore) expresses cause-and-effect rather than contrast, and takes main-clause word order."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "When a German clause ends with the conjugated verb ('...geregnet hat'), you need a subordinating conjunction such as 'obwohl' rather than a main-clause connector like 'trotzdem'.",
                    grammarRuleTag: "Subordinate Clauses (Obwohl vs. Trotzdem)"
                ),
                QuizQuestion(
                    id: "qg-2",
                    skill: .grammar,
                    level: .b1,
                    type: .fillInBlank,
                    prompt: "Select the correct preposition and case for 'sich verlassen':",
                    contextGerman: "Kann ich mich bei diesem Projekt wirklich ______ verlassen?",
                    options: ["auf dich", "an dir", "über dich", "mit dir"],
                    correctOption: "auf dich",
                    optionExplanations: [
                        "auf dich": "Correct! 'Sich verlassen auf' always takes the Accusative case ('dich').",
                        "an dir": "Incorrect: 'Sich verlassen' uses the preposition 'auf', not 'an', and requires Accusative rather than Dative.",
                        "über dich": "Incorrect: 'Über' (+ Acc.) is used with verbs like 'sich freuen über', not 'sich verlassen'.",
                        "mit dir": "Incorrect: 'Mit' (+ Dat.) does not pair with 'sich verlassen'."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "Fixed verb-preposition pairs (Verben mit Präpositionen) should be memorized together with their case: sich verlassen auf + Akkusativ.",
                    grammarRuleTag: "Verbs with Prepositions"
                ),
                QuizQuestion(
                    id: "qg-3",
                    skill: .grammar,
                    level: .b1,
                    type: .sentenceOrdering,
                    prompt: "Tap the words in the correct order to form a grammatically sound German sentence with an indirect question:",
                    contextGerman: "English: Could you tell me when the next train to Vienna departs?",
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [],
                    scrambledTokens: ["Können", "Sie", "mir", "sagen,", "wann", "der", "nächste", "Zug", "abfährt?"],
                    correctOrderedSentence: "Können Sie mir sagen, wann der nächste Zug abfährt?",
                    generalExplanation: "In an indirect question introduced by 'wann', the separable prefix and verb stem rejoin at the end of the subordinate clause ('abfährt').",
                    grammarRuleTag: "Indirect Questions & Separable Verbs"
                ),
                QuizQuestion(
                    id: "qg-4",
                    skill: .vocabulary,
                    level: .b1,
                    type: .matching,
                    prompt: "Match each German workplace and daily-life term with its accurate English meaning:",
                    contextGerman: nil,
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [
                        MatchingPair(german: "die Krankmeldung", english: "sick-leave notice"),
                        MatchingPair(german: "der Anschlusszug", english: "connecting train"),
                        MatchingPair(german: "die Überweisung", english: "medical referral"),
                        MatchingPair(german: "die Nebenkosten", english: "utility charges")
                    ],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "Compound nouns in German combine two roots (e.g., Anschluss + Zug = connecting train) and always take the gender of the final component.",
                    grammarRuleTag: "Compound Nouns"
                )
            ]
        ),

        // Deck 2: B2 Nuance, Idioms & Reading/Listening Mini-Quiz
        QuizDeck(
            id: "quiz-b2-workplace-nuance",
            title: "B2 Precision: Idioms & Register",
            subtitle: "Test B2 functional verb structures, genitive prepositions, and listening context.",
            level: .b2,
            primarySkill: .vocabulary,
            isWeeklyProgressTest: false,
            estimatedMinutes: 5,
            questions: [
                QuizQuestion(
                    id: "qb2-1",
                    skill: .vocabulary,
                    level: .b2,
                    type: .multipleChoice,
                    prompt: "Which verb completes the B2 functional verb phrase (Nomen-Verb-Verbindung) meaning 'to reach an agreement'?",
                    contextGerman: "Nach langen Verhandlungen haben beide Seiten endlich eine Vereinbarung ______.",
                    options: ["getroffen", "gemacht", "gelegt", "gezogen"],
                    correctOption: "getroffen",
                    optionExplanations: [
                        "getroffen": "Correct! In formal German, 'eine Vereinbarung treffen' (or 'eine Entscheidung treffen') is the idiomatic collocation.",
                        "gemacht": "Incorrect: While English says 'make an agreement', 'eine Vereinbarung machen' sounds unidiomatic in B2 German.",
                        "gelegt": "Incorrect: 'Legen' pairs with 'den Grundstein legen' or 'Wert legen auf', not 'Vereinbarung'.",
                        "gezogen": "Incorrect: 'Ziehen' pairs with 'in Betracht ziehen' (to consider) or 'Konsequenzen ziehen'."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "Nomen-Verb-Verbindungen (noun-verb collocations) are essential at B2 level: eine Vereinbarung treffen, in Kauf nehmen, zur Verfügung stellen.",
                    grammarRuleTag: "Nomen-Verb-Verbindungen"
                ),
                QuizQuestion(
                    id: "qb2-2",
                    skill: .grammar,
                    level: .b2,
                    type: .fillInBlank,
                    prompt: "Choose the correct Genitive form after 'trotz':",
                    contextGerman: "Trotz ______ kam der Nachtzug fast pünktlich am Wiener Hauptbahnhof an.",
                    options: ["einer kurzen Weichenstörung", "einem kurzen Weichenstörung", "eine kurze Weichenstörung", "einer kurzer Weichenstörung"],
                    correctOption: "einer kurzen Weichenstörung",
                    optionExplanations: [
                        "einer kurzen Weichenstörung": "Correct! 'Die Weichenstörung' is feminine; in Genitive singular, 'eine' becomes 'einer' and the adjective takes '-en'.",
                        "einem kurzen Weichenstörung": "Incorrect: 'Einem' is masculine/neuter Dative, whereas 'Weichenstörung' (-ung) is always feminine.",
                        "eine kurze Weichenstörung": "Incorrect: 'Eine kurze' is Nominative/Accusative, but 'trotz' requires the Genitive case.",
                        "einer kurzer Weichenstörung": "Incorrect: After the inflected article 'einer', the weak adjective ending must be '-en' ('kurzen'), not '-er'."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "All nouns ending in '-ung' are feminine ('die'). After genitive prepositions like 'trotz', 'während', and 'wegen', feminine singular takes 'der/einer + adjective-en'.",
                    grammarRuleTag: "Genitive Prepositions & Adjective Endings"
                ),
                QuizQuestion(
                    id: "qb2-3",
                    skill: .grammar,
                    level: .b2,
                    type: .sentenceOrdering,
                    prompt: "Order the segments to form a B2 sentence with 'um ... zu' (in order to):",
                    contextGerman: "English: A technician is coming by tomorrow morning in order to check the pressure in the basement.",
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [],
                    scrambledTokens: ["Morgen", "kommt", "ein", "Handwerker,", "um", "den", "Druck", "zu", "prüfen."],
                    correctOrderedSentence: "Morgen kommt ein Handwerker, um den Druck zu prüfen.",
                    generalExplanation: "In an 'um ... zu' purpose clause, 'um' stands immediately after the comma and 'zu + infinitive' ('zu prüfen') stands at the very end.",
                    grammarRuleTag: "Infinitive Clauses (um ... zu)"
                )
            ]
        ),

        // Deck 3: NEW B1-B2 Reading & Listening Context Quiz
        QuizDeck(
            id: "quiz-b1-b2-everyday-communication",
            title: "Everyday German: Housing, Rail & Office",
            subtitle: "Practical scenarios testing reading notices, rail announcements, and polite requests.",
            level: .b1,
            primarySkill: .listening,
            isWeeklyProgressTest: false,
            estimatedMinutes: 4,
            questions: [
                QuizQuestion(
                    id: "qev-1",
                    skill: .listening,
                    level: .b1,
                    type: .multipleChoice,
                    prompt: "You hear this on a station loudspeaker: „Wegen Bauarbeiten wurde zwischen Freiburg und Basel ein Schienenersatzverkehr eingerichtet.“ What should you do?",
                    contextGerman: "„Bitte folgen Sie den Schildern zum Busbahnhof am Ausgang West.“",
                    options: [
                        "Walk to the West Exit bus station to take the replacement bus",
                        "Wait on the train platform for the next high-speed ICE",
                        "Buy a new airplane ticket at the service counter"
                    ],
                    correctOption: "Walk to the West Exit bus station to take the replacement bus",
                    optionExplanations: [
                        "Walk to the West Exit bus station to take the replacement bus": "Correct! 'Schienenersatzverkehr' (SEV) means replacement buses are running instead of trains.",
                        "Wait on the train platform for the next high-speed ICE": "Incorrect: The track is closed due to construction ('Wegen Bauarbeiten').",
                        "Buy a new airplane ticket at the service counter": "Incorrect: Your rail ticket remains valid on the replacement bus."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "Recognizing 'Schienenersatzverkehr' (SEV) immediately tells you to look for replacement bus signs outside the station.",
                    grammarRuleTag: "Listening Context · Public Transport"
                ),
                QuizQuestion(
                    id: "qev-2",
                    skill: .vocabulary,
                    level: .b1,
                    type: .matching,
                    prompt: "Match each German housing & rental term with its meaning:",
                    contextGerman: nil,
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [
                        MatchingPair(german: "der Mietvertrag", english: "lease agreement"),
                        MatchingPair(german: "die Kaution", english: "security deposit"),
                        MatchingPair(german: "bezugsfrei", english: "ready to move into"),
                        MatchingPair(german: "die Hausverwaltung", english: "property management")
                    ],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "These four terms appear in almost every German apartment listing and viewing conversation.",
                    grammarRuleTag: "Housing & Rental Vocabulary"
                )
            ]
        ),

        // Deck 4: Comprehensive Weekly Progress Test (Covers Reading, Vocabulary, Listening, Grammar)
        QuizDeck(
            id: "quiz-weekly-progress-test",
            title: "Weekly Progress Test (B1–B2)",
            subtitle: "A balanced check across Reading, Vocabulary, Listening, and Grammar to highlight which skills need practice.",
            level: .b1,
            primarySkill: .grammar,
            isWeeklyProgressTest: true,
            estimatedMinutes: 6,
            questions: [
                QuizQuestion(
                    id: "qw-1-reading",
                    skill: .reading,
                    level: .b1,
                    type: .multipleChoice,
                    prompt: "Read the short notice and choose the accurate summary:",
                    contextGerman: "„Wegen dringender Wartungsarbeiten an der Wasserleitung bleibt das Wasser im gesamten Haus am Donnerstag zwischen 9:00 und 12:00 Uhr abgestellt. Wir bitten um Ihr Verständnis.“",
                    options: [
                        "The water supply in the building will be turned off on Thursday morning for maintenance",
                        "Hot water will cost extra on Thursdays starting next month",
                        "Residents must read their water meters before Thursday at noon"
                    ],
                    correctOption: "The water supply in the building will be turned off on Thursday morning for maintenance",
                    optionExplanations: [
                        "The water supply in the building will be turned off on Thursday morning for maintenance": "Correct! 'Wartungsarbeiten' means maintenance work, and 'bleibt ... abgestellt' means remains shut off.",
                        "Hot water will cost extra on Thursdays starting next month": "Incorrect: The notice mentions maintenance work ('Wartungsarbeiten'), not price changes.",
                        "Residents must read their water meters before Thursday at noon": "Incorrect: No meter reading ('Zählerstand ablesen') is requested in the notice."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "In building notices, 'Wartungsarbeiten' (maintenance work) and 'abgestellt' (shut off) are high-frequency practical terms.",
                    grammarRuleTag: "Reading Comprehension · Everyday Notices"
                ),
                QuizQuestion(
                    id: "qw-2-listening",
                    skill: .listening,
                    level: .b1,
                    type: .fillInBlank,
                    prompt: "Recall the station announcement: which phrase means 'in reverse coach order'?",
                    contextGerman: "Bitte beachten Sie, dass der ICE heute in ______ Wagenreihung verkehrt.",
                    options: ["umgekehrter", "ausgefallener", "verspäteter", "geschlossener"],
                    correctOption: "umgekehrter",
                    optionExplanations: [
                        "umgekehrter": "Correct! 'In umgekehrter Wagenreihung' means the train coaches are arranged in reverse order.",
                        "ausgefallener": "Incorrect: 'Ausgefallen' means canceled (or unusual), not reversed.",
                        "verspäteter": "Incorrect: 'Verspätet' means delayed.",
                        "geschlossener": "Incorrect: 'Geschlossen' means closed."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "'In umgekehrter Wagenreihung' is one of the most useful phrases to recognize in German railway announcements.",
                    grammarRuleTag: "Listening Recall · Rail Announcements"
                ),
                QuizQuestion(
                    id: "qw-3-vocab",
                    skill: .vocabulary,
                    level: .b2,
                    type: .matching,
                    prompt: "Match each B1–B2 verb or noun with its English equivalent:",
                    contextGerman: nil,
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [
                        MatchingPair(german: "berücksichtigen", english: "to take into account"),
                        MatchingPair(german: "vorbeugen (+ Dat.)", english: "to prevent"),
                        MatchingPair(german: "das Ersatzteil", english: "spare part"),
                        MatchingPair(german: "sich zurechtfinden", english: "to find one's way around")
                    ],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "Recognizing prefixes like 'vor-' (vorbeugen) and 'berück-' (berücksichtigen) helps unlock B2 reading and listening fluency.",
                    grammarRuleTag: "Core B1–B2 Vocabulary"
                ),
                QuizQuestion(
                    id: "qw-4-grammar",
                    skill: .grammar,
                    level: .b2,
                    type: .sentenceOrdering,
                    prompt: "Arrange the words to form a polite subjunctive (Konjunktiv II) request:",
                    contextGerman: "English: Could we postpone the appointment until next Tuesday?",
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [],
                    scrambledTokens: ["Könnten", "wir", "den", "Termin", "auf", "nächsten", "Dienstag", "verschieben?"],
                    correctOrderedSentence: "Könnten wir den Termin auf nächsten Dienstag verschieben?",
                    generalExplanation: "With modal verbs like 'könnten', the conjugated modal stands first in a yes/no question and the main infinitive ('verschieben') stands at the end.",
                    grammarRuleTag: "Konjunktiv II & Modal Verbs"
                )
            ]
        )
    ]

    // MARK: - 5. Class Notes Arranged by Date (Only Today's 30 Nov 2026 Note with 10_erkundungen_b2_4A.mp3)

    static let classNoteSessions: [ClassNoteSession] = [
        // TODAY'S CLASS NOTE (2026-11-30) — Was wir von anderen Kulturen lernen können (10_erkundungen_b2_4A.mp3)
        ClassNoteSession(
            id: "classnote-2026-11-30",
            dateISO: "2026-11-30",
            displayDateLabel: "Today · 30 Nov 2026",
            courseTitle: "Was wir von anderen Kulturen lernen können",
            subtitle: "Interview mit Gundula Gwenn Hiller · Interkulturelle Kompetenz (Kopf – Herz – Hände)",
            level: .b2,
            teacherOrSourceTag: "Erkundungen B2 · Track 10 (10_erkundungen_b2_4A.mp3)",
            listeningSection: ClassNoteListeningSection(
                title: "Was wir von anderen Kulturen lernen können (Interview mit Gundula Gwenn Hiller)",
                audioFileName: "10_erkundungen_b2_4A.mp3",
                summaryNote: "Compare the complete German transcript and English translation side-by-side while playing 10_erkundungen_b2_4A.mp3.",
                parallelTranscript: [
                    ParallelTranscriptPair(
                        id: "turn-1",
                        turnNumber: 1,
                        speakerGerman: "Moderatorin",
                        speakerEnglish: "Moderator",
                        germanParagraphs: [
                            "Herzlich willkommen, liebe Zuhörerinnen und Zuhörer. Bei unserer heutigen Gesprächszeit über unseren Alltag steht das Thema „Andere Kulturen und wir“ im Mittelpunkt.",
                            "Dazu möchte ich Gundula Gwenn Hiller begrüßen, Autorin des Buches „Was wir von anderen Kulturen lernen können“.",
                            "Frau Hiller, Sie beschäftigen sich beruflich mit interkultureller Kompetenz und Migration. Und ich falle gleich einmal mit der Tür ins Haus: Was sind denn die wichtigsten Aspekte anderer Kulturen, von denen wir als Deutsche lernen können?"
                        ],
                        englishParagraphs: [
                            "A very warm welcome to all our listeners. In today's discussion about our everyday lives, our focus is on the topic of \"Other Cultures and Us\".",
                            "I would like to welcome Gundula Gwenn Hiller, the author of the book What We Can Learn from Other Cultures.",
                            "Ms. Hiller, you work professionally in the fields of intercultural competence and migration. Let me get straight to the point: What are the most important aspects of other cultures that we Germans can learn from?"
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-2",
                        turnNumber: 2,
                        speakerGerman: "Frau Hiller",
                        speakerEnglish: "Ms. Hiller",
                        germanParagraphs: [
                            "Ich gehe immer erst einmal von dem aus, was wir Deutschen gut können – und was wir nicht so gut können in Bezug auf unsere Alltagsgestaltung, unsere längerfristige Lebensplanung sowie darauf, wie wir miteinander kommunizieren, wie wir unsere Beziehungen und Themen wie Gesundheit und Nachhaltigkeit gestalten.",
                            "Aber bleiben wir zunächst bei den alltäglichen Dingen und der Frage, wie wir durch die Welt gehen.",
                            "Was wir von anderen Kulturen lernen können, ist Gelassenheit, auch ein bisschen spontaner reagieren, den Moment genießen und generell unverkrampfter an Probleme herangehen.",
                            "Wir könnten mit mehr Leichtigkeit in die Arbeit gehen, die mit Pflicht behafteten Dinge unseres Lebens ein bisschen mehr auf die leichte Schulter nehmen."
                        ],
                        englishParagraphs: [
                            "I always start by looking at what we Germans are good at – and what we are not so good at. This includes how we organise our everyday lives, our long-term life planning, how we communicate with each other, how we manage our relationships, and how we deal with topics such as health and sustainability.",
                            "But let's first focus on everyday things and the question of how we go through life.",
                            "What we can learn from other cultures is being more relaxed, reacting a little more spontaneously, enjoying the present moment and generally approaching problems in a more relaxed way.",
                            "We could approach our work with a lighter attitude and take the things in our lives that are associated with duties and responsibilities a little less seriously."
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-3",
                        turnNumber: 3,
                        speakerGerman: "Moderatorin",
                        speakerEnglish: "Moderator",
                        germanParagraphs: [
                            "Wie können wir unser Verständnis für andere Kulturen und deren Sichtweisen verbessern?"
                        ],
                        englishParagraphs: [
                            "How can we improve our understanding of other cultures and their perspectives?"
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-4",
                        turnNumber: 4,
                        speakerGerman: "Frau Hiller",
                        speakerEnglish: "Ms. Hiller",
                        germanParagraphs: [
                            "Ich sage immer: Reisen bildet. Es ist einfach immer wieder bereichernd, neue Länder zu erkunden.",
                            "Wobei ich damit keine Pauschalreisen und vorgefertigten Packages meine, bei denen alles durchorganisiert ist. Ich meine das Reisen, um andere Kulturen kennenzulernen, mit Menschen aus anderen Kulturen in Berührung zu kommen und mit ihnen Gedanken auszutauschen.",
                            "Natürlich ist Sprachenlernen auch ein wichtiger Aspekt. Je besser ich mich in Fremdsprachen unterhalten kann, desto größer ist die Chance, mit anderen Menschen ins Gespräch zu kommen.",
                            "Außerdem sind Auslandsaufenthalte während des Studiums wertvoll.",
                            "Wir können aber auch in der eigenen Stadt, am eigenen Wohnort, den Kontakt mit Menschen suchen, die zugewandert sind, und zu ihren Veranstaltungen gehen.",
                            "Studierende können zu Hause den Kontakt zu internationalen Studierenden suchen.",
                            "Eine andere Möglichkeit wäre, auch im eigenen Arbeitsumfeld zu schauen, woher die Menschen kommen, und den Kontakt mit ihnen aufzunehmen.",
                            "Zudem können wir interkulturelle Trainings besuchen, um mehr Verständnis für andere Kulturen, Werte und Verhaltensweisen zu bekommen."
                        ],
                        englishParagraphs: [
                            "I always say: Travelling broadens your horizons. It is always enriching to explore new countries.",
                            "However, I don't mean package holidays or pre-arranged travel packages where everything is completely organised. I mean travelling to get to know other cultures, to come into contact with people from different cultures and to exchange ideas with them.",
                            "Of course, learning languages is also an important aspect. The better I can communicate in foreign languages, the greater the chance that I will be able to start conversations with other people.",
                            "In addition, spending time abroad during university studies is valuable.",
                            "However, we can also look for contact with people who have immigrated to our country in our own city or where we live and attend their events.",
                            "Students can also seek contact with international students at their universities.",
                            "Another possibility is to look at our own workplace, find out where our colleagues come from and establish contact with them.",
                            "Furthermore, we can attend intercultural training courses to gain a better understanding of other cultures, values and behaviours."
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-5",
                        turnNumber: 5,
                        speakerGerman: "Moderatorin",
                        speakerEnglish: "Moderator",
                        germanParagraphs: [
                            "Inwiefern können denn die Werte und Traditionen anderer Kulturen unser Verständnis für unsere eigenen Werte und Traditionen beeinflussen?"
                        ],
                        englishParagraphs: [
                            "To what extent can the values and traditions of other cultures influence our understanding of our own values and traditions?"
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-6",
                        turnNumber: 6,
                        speakerGerman: "Frau Hiller",
                        speakerEnglish: "Ms. Hiller",
                        germanParagraphs: [
                            "Die Basis dafür sind Offenheit und Neugier. Nur dann habe ich überhaupt Lust oder Motivation, mich mit anderen Werten, Verhaltensweisen oder Weltanschauungen auseinanderzusetzen.",
                            "Es gibt ein Fachwort, das heißt Ethnozentrismus. Das bedeutet: Wenn ich davon überzeugt bin, dass meine Kultur die beste ist, dann ist da nicht so viel zu machen.",
                            "Wenn ich aber erkenne, dass so ein Blick über den eigenen Tellerrand hinaus wertvoll sein kann und ich Interesse daran habe, meinen eigenen Horizont zu öffnen, bin ich bereit, mir andere Dinge anzuschauen und vielleicht sogar zu übernehmen."
                        ],
                        englishParagraphs: [
                            "The foundation for this is openness and curiosity. Only then do I have the interest or motivation to engage with other values, behaviours or worldviews.",
                            "There is a technical term called ethnocentrism. It means that if I am convinced that my own culture is the best, then there is not much that can be done.",
                            "However, if I recognise that looking beyond my own perspective can be valuable and I am interested in broadening my horizons, I become willing to explore other things and perhaps even adopt some of them."
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-7",
                        turnNumber: 7,
                        speakerGerman: "Moderatorin",
                        speakerEnglish: "Moderator",
                        germanParagraphs: [
                            "Wie hilft die interkulturelle Kompetenz, mich für andere Kulturen zu öffnen?"
                        ],
                        englishParagraphs: [
                            "How does intercultural competence help me become more open to other cultures?"
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-8",
                        turnNumber: 8,
                        speakerGerman: "Frau Hiller",
                        speakerEnglish: "Ms. Hiller",
                        germanParagraphs: [
                            "Interkulturelle Kompetenz findet auf drei Ebenen statt.",
                            "Wir müssen uns eine Person vorstellen, bei der ich den Kopf, das Herz und die Arme markieren würde.",
                            "Der Kopf steht für das Wissen über andere Kulturen und kulturelle Unterschiede.",
                            "Das Herz ist die Haltung, dass andere Dinge auch gut und spannend sein können, also dieses Gegenstück von Ethnozentrismus.",
                            "Die Arme, die Hände repräsentieren die Handlungsebene, die interkulturelle Handlungskompetenz.",
                            "Das fängt an bei Sprachkenntnissen und geht über in kommunikative Fähigkeiten.",
                            "Wenn zwei Personen, die nicht dieselbe Sprache sprechen, sich trotzdem irgendwie verständigen und eine gute Beziehung herstellen können – das ist die Kompetenz, die wir unter interkultureller Handlungskompetenz zusammenfassen."
                        ],
                        englishParagraphs: [
                            "Intercultural competence takes place on three different levels.",
                            "We should imagine a person whose head, heart and hands I would identify.",
                            "The head represents knowledge about other cultures and cultural differences.",
                            "The heart represents the attitude that other ways of doing things can also be good and interesting. In other words, it is the opposite of ethnocentrism.",
                            "The arms and hands represent the action level, which is intercultural action competence.",
                            "This starts with language skills and extends to communication abilities.",
                            "If two people who do not speak the same language can still somehow communicate with each other and establish a good relationship, that is the ability we describe as intercultural action competence."
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-9",
                        turnNumber: 9,
                        speakerGerman: "Moderatorin",
                        speakerEnglish: "Moderator",
                        germanParagraphs: [
                            "Wie vermeiden wir eigentlich, in stereotype Denkmuster zu verfallen, wenn wir uns mit anderen Kulturen auseinandersetzen?"
                        ],
                        englishParagraphs: [
                            "How can we actually avoid falling into stereotypical ways of thinking when dealing with other cultures?"
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-10",
                        turnNumber: 10,
                        speakerGerman: "Frau Hiller",
                        speakerEnglish: "Ms. Hiller",
                        germanParagraphs: [
                            "Das lässt sich nicht vermeiden. Unser Gehirn ist so strukturiert, dass wir kognitive Referenzpunkte brauchen, um die Welt zu verstehen und einzuordnen.",
                            "Aber wichtig ist es, sich der Stereotypen bewusst zu sein.",
                            "Nur wenn ich mir bewusst bin, dass ich Klischeevorstellungen habe und die auch ab und zu hinterfrage, dann bin ich bereit, die vorhandenen Vorstellungen über andere Kulturen zu erweitern oder zu differenzieren."
                        ],
                        englishParagraphs: [
                            "That cannot be completely avoided. Our brains are structured in such a way that we need cognitive reference points to understand and categorise the world around us.",
                            "However, it is important to be aware of stereotypes.",
                            "Only when I recognise that I have stereotypical ideas and occasionally question them am I willing to expand or differentiate my existing perceptions of other cultures."
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-11",
                        turnNumber: 11,
                        speakerGerman: "Moderatorin",
                        speakerEnglish: "Moderator",
                        germanParagraphs: [
                            "Können wir irgendwie sicherstellen, dass wir die kulturelle Identität anderer nicht verletzen?"
                        ],
                        englishParagraphs: [
                            "Can we somehow ensure that we do not offend the cultural identity of others?"
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "turn-12",
                        turnNumber: 12,
                        speakerGerman: "Frau Hiller",
                        speakerEnglish: "Ms. Hiller",
                        germanParagraphs: [
                            "Das können wir nicht sicherstellen.",
                            "Es gibt Situationen, in denen ich nicht von meinen Prinzipien abweichen kann oder möchte. Wenn sie zu sehr mit meinem eigenen Wertesystem kollidieren, kann ich noch so sehr kulturell kompetent sein, ich kann über meine eigenen Bedürfnisse trotzdem nicht komplett hinweggehen.",
                            "Es ist alles sehr, sehr komplex. Es kommt auch immer auf den Kontext an und die Hierarchie zwischen den handelnden Personen.",
                            "Wir können uns also nicht immer komplett auf andere einstellen, aber wenn beide Seiten ein Stück aufeinander zugehen und auch Transparenz herrscht, macht das einen Unterschied."
                        ],
                        englishParagraphs: [
                            "We cannot guarantee that.",
                            "There are situations in which I cannot or do not want to compromise on my principles. If these principles conflict too strongly with my own value system, then no matter how culturally competent I am, I still cannot completely disregard my own needs.",
                            "Everything is very, very complex. It also always depends on the context and the hierarchy between the people involved.",
                            "Therefore, we cannot always adapt ourselves completely to others. However, if both sides make an effort to move towards each other and there is also transparency, it makes a difference."
                        ]
                    )
                ],
                studyGuide: ClassNoteStudyGuide(
                    summaryTitle: "1. English Summary of the Interview",
                    summaryPoints: [
                        "1. Gelassenheit – Being more relaxed and patient.",
                        "2. Spontaneität – Reacting more spontaneously.",
                        "3. Den Moment genießen – Enjoying the present moment.",
                        "4. Probleme unverkrampfter angehen – Approaching problems in a more relaxed way.",
                        "5. Mehr Leichtigkeit im Alltag – Bringing more lightness into everyday life."
                    ],
                    summaryConclusion: "Gundula Hiller also recommends travelling, learning foreign languages, meeting people from other cultures, participating in international events, and attending intercultural training. Her main message is that we should be open-minded, curious, and willing to learn from others.",
                    keyExpressions: [
                        ClassNoteExpressionNote(
                            germanExpression: "Mit der Tür ins Haus fallen",
                            englishMeaning: "To get straight to the point without introducing the topic",
                            exampleGerman: "Ich falle gleich mit der Tür ins Haus.",
                            exampleEnglish: "I'll get straight to the point."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Reisen bildet",
                            englishMeaning: "Travelling broadens your horizons / educates",
                            exampleGerman: "Ich sage immer: Reisen bildet.",
                            exampleEnglish: "I always say: Travelling broadens your horizons."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Mit etwas in Berührung kommen",
                            englishMeaning: "To come into contact with something",
                            exampleGerman: "Durch Reisen komme ich mit anderen Kulturen in Berührung.",
                            exampleEnglish: "Through travelling, I come into contact with other cultures."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Den eigenen Horizont erweitern / öffnen",
                            englishMeaning: "To broaden one's horizons",
                            exampleGerman: "Reisen hilft mir, meinen Horizont zu erweitern.",
                            exampleEnglish: "Travelling helps me broaden my horizons."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Über den eigenen Tellerrand hinausschauen",
                            englishMeaning: "To look beyond one's own perspective",
                            exampleGerman: "Wir sollten über unseren eigenen Tellerrand hinausschauen.",
                            exampleEnglish: "We should look beyond our own perspective."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Auf die leichte Schulter nehmen",
                            englishMeaning: "To take something lightly / less seriously",
                            exampleGerman: "Wir könnten Pflichten ein bisschen mehr auf die leichte Schulter nehmen.",
                            exampleEnglish: "We could take duties a little less seriously."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Aufeinander zugehen",
                            englishMeaning: "To approach each other / make an effort to understand each other",
                            exampleGerman: "Beide Kulturen müssen aufeinander zugehen.",
                            exampleEnglish: "Both cultures must make an effort to understand each other."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Von Prinzipien abweichen",
                            englishMeaning: "To compromise on / deviate from one's principles",
                            exampleGerman: "Es gibt Situationen, in denen ich nicht von meinen Prinzipien abweichen möchte.",
                            exampleEnglish: "There are situations in which I do not want to compromise on my principles."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Sich mit etwas auseinandersetzen",
                            englishMeaning: "To engage / grapple thoroughly with something",
                            exampleGerman: "Wir setzen uns mit anderen Werten und Weltanschauungen auseinander.",
                            exampleEnglish: "We engage with other values and worldviews."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Klischeevorstellungen hinterfragen",
                            englishMeaning: "To question stereotypical assumptions",
                            exampleGerman: "Man sollte seine eigenen Klischeevorstellungen ab und zu hinterfragen.",
                            exampleEnglish: "One should question one's own stereotypical assumptions from time to time."
                        )
                    ],
                    competenceLevels: [
                        InterculturalCompetenceLevel(
                            emoji: "🧠",
                            symbolTitle: "1. Kopf – Knowledge (Wissen)",
                            descriptionEnglish: "Understanding other cultures, traditions, and cultural differences.",
                            exampleEnglish: "Example: Knowing about German and Indian traditions."
                        ),
                        InterculturalCompetenceLevel(
                            emoji: "❤️",
                            symbolTitle: "2. Herz – Attitude (Haltung)",
                            descriptionEnglish: "Being open-minded, curious, and respectful towards other cultures (the opposite of ethnocentrism).",
                            exampleEnglish: "Example: Accepting that other ways of living can also be good."
                        ),
                        InterculturalCompetenceLevel(
                            emoji: "🤝",
                            symbolTitle: "3. Hände – Action (Handlungskompetenz)",
                            descriptionEnglish: "Communicating and building relationships despite cultural or language differences.",
                            exampleEnglish: "Example: Finding a way to communicate with a German colleague even when your German is not perfect."
                        )
                    ],
                    speakingQuestions: [
                        B2SpeakingQAItem(
                            id: "b2-speak-1",
                            questionGerman: "Frage 1: Was können Deutsche von anderen Kulturen lernen?",
                            answerGerman: "Deutsche können von anderen Kulturen lernen, gelassener und spontaner zu sein. Außerdem könnten sie versuchen, den Moment mehr zu genießen und Probleme entspannter anzugehen.",
                            answerEnglish: "Germans can learn to be more relaxed and spontaneous. They could also try to enjoy the present moment and approach problems more calmly."
                        ),
                        B2SpeakingQAItem(
                            id: "b2-speak-2",
                            questionGerman: "Frage 2: Wie kann man andere Kulturen besser kennenlernen?",
                            answerGerman: "Man kann andere Kulturen durch Reisen, Sprachenlernen und persönliche Kontakte kennenlernen. Außerdem kann man internationale Veranstaltungen besuchen und sich mit Menschen aus anderen Ländern austauschen.",
                            answerEnglish: "One can get to know other cultures through travelling, language learning, and personal contacts, as well as attending international events and exchanging ideas."
                        ),
                        B2SpeakingQAItem(
                            id: "b2-speak-3",
                            questionGerman: "Frage 3: Was bedeutet Ethnozentrismus?",
                            answerGerman: "Ethnozentrismus bedeutet, dass man die eigene Kultur für besser als andere Kulturen hält. Meiner Meinung nach sollte man offen für andere Kulturen sein und verschiedene Perspektiven akzeptieren.",
                            answerEnglish: "Ethnocentrism means considering one's own culture better than other cultures. In my opinion, one should be open to other cultures and accept different perspectives."
                        ),
                        B2SpeakingQAItem(
                            id: "b2-speak-4",
                            questionGerman: "Frage 4: Wie kann man Stereotype vermeiden?",
                            answerGerman: "Man sollte sich bewusst sein, dass man bestimmte Vorurteile oder Klischeevorstellungen hat. Außerdem sollte man diese Vorstellungen regelmäßig hinterfragen und nicht alle Menschen einer Kultur gleich beurteilen.",
                            answerEnglish: "One should be aware of having certain prejudices or clichés, question them regularly, and not judge all people from a culture the same way."
                        ),
                        B2SpeakingQAItem(
                            id: "b2-speak-5",
                            questionGerman: "Frage 5: Was bedeutet interkulturelle Kompetenz?",
                            answerGerman: "Interkulturelle Kompetenz bedeutet, dass man andere Kulturen versteht, respektiert und mit Menschen aus unterschiedlichen Kulturen erfolgreich kommunizieren kann (Kopf – Herz – Hände).",
                            answerEnglish: "Intercultural competence means understanding and respecting other cultures and communicating successfully with people from different cultures (Head – Heart – Hands)."
                        )
                    ]
                ),
                userTranscriptGerman: "",
                userTranslationEnglish: "",
                comprehensionQuestions: [
                    ListeningQuestion(
                        id: "cn-10-q1",
                        kind: .mainIdea,
                        prompt: "Was können Deutsche laut Gundula Gwenn Hiller vor allem von anderen Kulturen lernen?",
                        sentenceWithBlank: nil,
                        options: [
                            "Gelassenheit, Spontaneität, den Moment zu genießen und unverkrampfter an Probleme heranzugehen",
                            "Noch detailliertere langfristige Lebenspläne und strengere Regeln aufzustellen",
                            "Ausschließlich Pauschalreisen zu buchen, bei denen alles durchorganisiert ist"
                        ],
                        correctAnswer: "Gelassenheit, Spontaneität, den Moment zu genießen und unverkrampfter an Probleme heranzugehen",
                        explanation: "Frau Hiller betont Gelassenheit, spontaner reagieren, den Moment genießen, unverkrampfter an Probleme herangehen und mehr Leichtigkeit im Alltag."
                    ),
                    ListeningQuestion(
                        id: "cn-10-q2",
                        kind: .detailChoice,
                        prompt: "Wofür stehen „Kopf – Herz – Hände“ beim Modell der interkulturellen Kompetenz?",
                        sentenceWithBlank: nil,
                        options: [
                            "Kopf = Wissen über Kulturen, Herz = offene Haltung, Hände = interkulturelle Handlungskompetenz",
                            "Kopf = Grammatik, Herz = Sport, Hände = Handwerk",
                            "Kopf = Ethnozentrismus, Herz = Stereotype, Hände = Pauschalreisen"
                        ],
                        correctAnswer: "Kopf = Wissen über Kulturen, Herz = offene Haltung, Hände = interkulturelle Handlungskompetenz",
                        explanation: "Der Kopf steht für das Wissen, das Herz für die offene Haltung (Gegenstück zu Ethnozentrismus) und die Hände/Arme für die Handlungsebene."
                    ),
                    ListeningQuestion(
                        id: "cn-10-q3",
                        kind: .fillInBlank,
                        prompt: "Ergänze die Redewendung aus dem Interview („To look beyond one's own perspective“):",
                        sentenceWithBlank: "Wenn ich erkenne, dass so ein Blick über den eigenen ______ hinaus wertvoll sein kann…",
                        options: ["Tellerrand", "Schreibtisch", "Horizont", "Feierabend"],
                        correctAnswer: "Tellerrand",
                        explanation: "„Über den eigenen Tellerrand hinausschauen“ bedeutet, offen über die eigene gewohnte Perspektive hinauszublicken."
                    )
                ]
            ),
            readingPassage: ReadingPassage(
                id: "cn-read-2026-11-30",
                titleGerman: "Was wir von anderen Kulturen lernen können (Lesefassung & Analyse)",
                titleEnglish: "What We Can Learn from Other Cultures (Reading & Analysis)",
                level: .b2,
                format: .article,
                topic: "Interkulturelle Kompetenz · Kapitel 4A",
                estimatedMinutes: 6,
                summaryEnglish: "Key excerpts from the interview with author Gundula Gwenn Hiller with tap-to-inspect vocabulary and grammar.",
                paragraphs: [
                    ReadingParagraph(
                        id: "cn-p1",
                        speaker: "Moderatorin",
                        germanText: "Frau Hiller, Sie beschäftigen sich beruflich mit interkultureller Kompetenz und Migration. Und ich falle gleich einmal mit der Tür ins Haus: Was sind denn die wichtigsten Aspekte anderer Kulturen, von denen wir als Deutsche lernen können?",
                        englishTranslation: "Ms. Hiller, you work professionally in the fields of intercultural competence and migration. Let me get straight to the point: What are the most important aspects of other cultures that we Germans can learn from?"
                    ),
                    ReadingParagraph(
                        id: "cn-p2",
                        speaker: "Frau Hiller",
                        germanText: "Was wir von anderen Kulturen lernen können, ist Gelassenheit, auch ein bisschen spontaner reagieren, den Moment genießen und generell unverkrampfter an Probleme herangehen. Wir könnten mit mehr Leichtigkeit in die Arbeit gehen, die mit Pflicht behafteten Dinge unseres Lebens ein bisschen mehr auf die leichte Schulter nehmen.",
                        englishTranslation: "What we can learn from other cultures is being more relaxed, reacting a little more spontaneously, enjoying the present moment and generally approaching problems in a more relaxed way. We could approach our work with a lighter attitude and take the things in our lives that are associated with duties and responsibilities a little less seriously."
                    ),
                    ReadingParagraph(
                        id: "cn-p3",
                        speaker: "Frau Hiller",
                        germanText: "Die Basis dafür sind Offenheit und Neugier. Es gibt ein Fachwort, das heißt Ethnozentrismus. Das bedeutet: Wenn ich davon überzeugt bin, dass meine Kultur die beste ist, dann ist da nicht so viel zu machen. Wenn ich aber erkenne, dass so ein Blick über den eigenen Tellerrand hinaus wertvoll sein kann und ich Interesse daran habe, meinen eigenen Horizont zu öffnen, bin ich bereit, mir andere Dinge anzuschauen.",
                        englishTranslation: "The foundation for this is openness and curiosity. There is a technical term called ethnocentrism. It means that if I am convinced that my own culture is the best, then there is not much that can be done. However, if I recognise that looking beyond my own perspective can be valuable and I am interested in broadening my horizons, I become willing to explore other things."
                    ),
                    ReadingParagraph(
                        id: "cn-p4",
                        speaker: "Frau Hiller",
                        germanText: "Interkulturelle Kompetenz findet auf drei Ebenen statt: Der Kopf steht für das Wissen über andere Kulturen. Das Herz ist die Haltung, dass andere Dinge auch gut und spannend sein können. Die Arme und Hände repräsentieren die interkulturelle Handlungskompetenz. Wenn beide Seiten ein Stück aufeinander zugehen und auch Transparenz herrscht, macht das einen Unterschied.",
                        englishTranslation: "Intercultural competence takes place on three levels: The head represents knowledge about other cultures. The heart is the attitude that other ways can also be good and exciting. The arms and hands represent intercultural action competence. If both sides make an effort to move towards each other and there is transparency, it makes a difference."
                    )
                ],
                glossary: [
                    "gelassenheit": WordGlossaryEntry(
                        normalizedKey: "gelassenheit",
                        surfaceWord: "Gelassenheit",
                        lemma: "die Gelassenheit",
                        partOfSpeech: "Noun",
                        englishMeaning: "calmness, composure, serenity",
                        article: "die",
                        pluralForm: "no plural",
                        verbForms: nil,
                        exampleGerman: "In stressigen Situationen bewahrt sie immer eine beeindruckende Gelassenheit.",
                        exampleEnglish: "In stressful situations she always maintains impressive composure."
                    ),
                    "leichtigkeit": WordGlossaryEntry(
                        normalizedKey: "leichtigkeit",
                        surfaceWord: "Leichtigkeit",
                        lemma: "die Leichtigkeit",
                        partOfSpeech: "Noun",
                        englishMeaning: "lightness, ease, effortlessness",
                        article: "die",
                        pluralForm: "no plural",
                        verbForms: nil,
                        exampleGerman: "Wir könnten mit mehr Leichtigkeit in die Arbeit gehen.",
                        exampleEnglish: "We could approach our work with a lighter attitude."
                    ),
                    "ethnozentrismus": WordGlossaryEntry(
                        normalizedKey: "ethnozentrismus",
                        surfaceWord: "Ethnozentrismus",
                        lemma: "der Ethnozentrismus",
                        partOfSpeech: "Noun",
                        englishMeaning: "ethnocentrism (believing one's own culture is superior)",
                        article: "der",
                        pluralForm: "no plural",
                        verbForms: nil,
                        exampleGerman: "Das Herz steht für eine offene Haltung als Gegenstück von Ethnozentrismus.",
                        exampleEnglish: "The heart stands for an open attitude as the counterpart to ethnocentrism."
                    ),
                    "tellerrand": WordGlossaryEntry(
                        normalizedKey: "tellerrand",
                        surfaceWord: "Tellerrand",
                        lemma: "der Tellerrand",
                        partOfSpeech: "Noun (Idiom)",
                        englishMeaning: "edge of the plate (idiom: über den Tellerrand schauen = look beyond one's own perspective)",
                        article: "der",
                        pluralForm: "die Tellerränder",
                        verbForms: nil,
                        exampleGerman: "Ein Blick über den eigenen Tellerrand hinaus ist immer bereichernd.",
                        exampleEnglish: "Looking beyond one's own perspective is always enriching."
                    ),
                    "horizont": WordGlossaryEntry(
                        normalizedKey: "horizont",
                        surfaceWord: "Horizont",
                        lemma: "der Horizont",
                        partOfSpeech: "Noun",
                        englishMeaning: "horizon, scope of outlook",
                        article: "der",
                        pluralForm: "die Horizonte",
                        verbForms: nil,
                        exampleGerman: "Reisen hilft mir, meinen eigenen Horizont zu erweitern.",
                        exampleEnglish: "Travelling helps me broaden my own horizons."
                    ),
                    "haltung": WordGlossaryEntry(
                        normalizedKey: "haltung",
                        surfaceWord: "Haltung",
                        lemma: "die Haltung",
                        partOfSpeech: "Noun",
                        englishMeaning: "attitude, mindset, posture",
                        article: "die",
                        pluralForm: "die Haltungen",
                        verbForms: nil,
                        exampleGerman: "Eine offene Haltung erleichtert die Verständigung.",
                        exampleEnglish: "An open attitude makes understanding easier."
                    ),
                    "handlungskompetenz": WordGlossaryEntry(
                        normalizedKey: "handlungskompetenz",
                        surfaceWord: "Handlungskompetenz",
                        lemma: "die Handlungskompetenz",
                        partOfSpeech: "Noun",
                        englishMeaning: "action competence, ability to act effectively",
                        article: "die",
                        pluralForm: "die Handlungskompetenzen",
                        verbForms: nil,
                        exampleGerman: "Die Hände repräsentieren die interkulturelle Handlungskompetenz.",
                        exampleEnglish: "The hands represent intercultural action competence."
                    )
                ],
                questions: [
                    ReadingComprehensionQuestion(
                        id: "cn-rq1",
                        prompt: "Why does Frau Hiller say stereotypes cannot be completely avoided?",
                        options: [
                            "Because our brain needs cognitive reference points ('kognitive Referenzpunkte') to categorize the world",
                            "Because learning foreign languages reinforces stereotypes",
                            "Because stereotypes are taught in intercultural training courses"
                        ],
                        correctIndex: 0,
                        explanation: "Frau Hiller explains: 'Unser Gehirn ist so strukturiert, dass wir kognitive Referenzpunkte brauchen, um die Welt zu verstehen und einzuordnen.' What matters is questioning them ('hinterfragen')."
                    ),
                    ReadingComprehensionQuestion(
                        id: "cn-rq2",
                        prompt: "What makes the decisive difference when two cultures have conflicting principles or value systems?",
                        options: [
                            "When both sides move a step towards each other ('aufeinander zugehen') and maintain transparency",
                            "When one side completely abandons its own needs ('über die eigenen Bedürfnisse hinweggehen')",
                            "When people avoid all contact at work"
                        ],
                        correctIndex: 0,
                        explanation: "In the final turn, she concludes: 'wenn beide Seiten ein Stück aufeinander zugehen und auch Transparenz herrscht, macht das einen Unterschied.'"
                    )
                ],
                sourceStatus: .bundledOffline
            ),
            quizQuestions: [
                QuizQuestion(
                    id: "cn-quiz-1",
                    skill: .vocabulary,
                    level: .b2,
                    type: .multipleChoice,
                    prompt: "Welche Redewendung bedeutet „ohne lange Einleitung direkt zum Thema kommen“ (to get straight to the point)?",
                    contextGerman: "„Und ich falle gleich einmal ______: Was sind die wichtigsten Aspekte anderer Kulturen?“",
                    options: [
                        "mit der Tür ins Haus",
                        "über den eigenen Tellerrand",
                        "auf die leichte Schulter",
                        "aus allen Wolken"
                    ],
                    correctOption: "mit der Tür ins Haus",
                    optionExplanations: [
                        "mit der Tür ins Haus": "Correct! 'Mit der Tür ins Haus fallen' means to get straight to the point without a long introduction.",
                        "über den eigenen Tellerrand": "Incorrect: 'Über den eigenen Tellerrand hinausschauen' means to look beyond one's own perspective.",
                        "auf die leichte Schulter": "Incorrect: 'Etwas auf die leichte Schulter nehmen' means to take something lightly.",
                        "aus allen Wolken": "Incorrect: 'Aus allen Wolken fallen' means to be completely shocked/surprised."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "The moderator opens the interview with 'Und ich falle gleich einmal mit der Tür ins Haus'.",
                    grammarRuleTag: "Redewendungen · Kapitel 4A"
                ),
                QuizQuestion(
                    id: "cn-quiz-2",
                    skill: .vocabulary,
                    level: .b2,
                    type: .matching,
                    prompt: "Ordne die Ausdrücke aus dem Interview ihren englischen Bedeutungen zu:",
                    contextGerman: nil,
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [
                        MatchingPair(german: "über den Tellerrand schauen", english: "to look beyond one's perspective"),
                        MatchingPair(german: "auf die leichte Schulter nehmen", english: "to take something lightly"),
                        MatchingPair(german: "aufeinander zugehen", english: "to make an effort to understand each other"),
                        MatchingPair(german: "Klischees hinterfragen", english: "to question stereotypical assumptions")
                    ],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "These four expressions are essential B2 idioms for discussing intercultural communication.",
                    grammarRuleTag: "Wichtige Ausdrücke (Deutsch – Englisch)"
                ),
                QuizQuestion(
                    id: "cn-quiz-3",
                    skill: .grammar,
                    level: .b2,
                    type: .fillInBlank,
                    prompt: "Ergänze den proportionalen Vergleichssatz („Je … desto …“) aus dem Interview:",
                    contextGerman: "Je besser ich mich in Fremdsprachen unterhalten kann, ______ größer ist die Chance, mit anderen Menschen ins Gespräch zu kommen.",
                    options: ["desto", "als", "wie", "obwohl"],
                    correctOption: "desto",
                    optionExplanations: [
                        "desto": "Correct! 'Je + Komparativ (+ Verb am Ende), desto/umso + Komparativ (+ Verb an Position 2)' expresses proportional comparison.",
                        "als": "Incorrect: 'als' is used after a simple comparative ('besser als'), not to introduce the second clause of 'je ... desto'.",
                        "wie": "Incorrect: 'so ... wie' expresses equality, not proportional increase.",
                        "obwohl": "Incorrect: 'obwohl' expresses concession (although)."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "In 'Je ..., desto ...' sentences, the 'je'-clause is a subordinate clause (verb at the end: 'unterhalten kann') and the 'desto'-clause has the verb immediately after the comparative ('desto größer ist...').",
                    grammarRuleTag: "Proportionale Sätze (Je … desto …)"
                ),
                QuizQuestion(
                    id: "cn-quiz-4",
                    skill: .grammar,
                    level: .b2,
                    type: .sentenceOrdering,
                    prompt: "Bilde den B2-Antwortsatz zur Frage „Wie kann man meinen Horizont erweitern?“:",
                    contextGerman: "English: Travelling helps me broaden my horizons.",
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [],
                    scrambledTokens: ["Reisen", "hilft", "mir,", "meinen", "Horizont", "zu", "erweitern."],
                    correctOrderedSentence: "Reisen hilft mir, meinen Horizont zu erweitern.",
                    generalExplanation: "'Helfen' takes the Dative case ('mir') followed by an infinitive clause with 'zu + Infinitiv' ('zu erweitern') at the end.",
                    grammarRuleTag: "Infinitivsätze mit 'zu'"
                )
            ],
            vocabularyItems: [
                VocabularyItem(
                    id: "cn-voc-kultur",
                    germanTerm: "die Kultur",
                    englishMeaning: "culture",
                    level: .b1,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "die Kulturen",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "andere Kulturen kennenlernen (to get to know other cultures)",
                    exampleGerman: "Was können wir im Alltag von anderen Kulturen lernen?",
                    exampleEnglish: "What can we learn from other cultures in everyday life?",
                    phoneticHint: "kool-TOOR"
                ),
                VocabularyItem(
                    id: "cn-voc-gelassenheit",
                    germanTerm: "die Gelassenheit",
                    englishMeaning: "calmness, composure",
                    level: .b2,
                    topic: .health,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "no plural",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Adjective: gelassen (calm / relaxed)",
                    exampleGerman: "Was wir von anderen Kulturen lernen können, ist Gelassenheit.",
                    exampleEnglish: "What we can learn from other cultures is being more relaxed.",
                    phoneticHint: "geh-LAS-sen-hait"
                ),
                VocabularyItem(
                    id: "cn-voc-lebensplanung",
                    germanTerm: "die Lebensplanung",
                    englishMeaning: "life planning",
                    level: .b2,
                    topic: .dailyLife,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "die Lebensplanungen",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "längerfristige Lebensplanung (long-term life planning)",
                    exampleGerman: "In Deutschland spielt die längerfristige Lebensplanung oft eine große Rolle.",
                    exampleEnglish: "In Germany, long-term life planning often plays a major role.",
                    phoneticHint: "LAY-bens-plah-noong"
                ),
                VocabularyItem(
                    id: "cn-voc-leichtigkeit",
                    germanTerm: "die Leichtigkeit",
                    englishMeaning: "lightness, ease",
                    level: .b2,
                    topic: .health,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "no plural",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "mit mehr Leichtigkeit in die Arbeit gehen",
                    exampleGerman: "Wir könnten mit mehr Leichtigkeit in die Arbeit gehen.",
                    exampleEnglish: "We could approach our work with a lighter attitude.",
                    phoneticHint: "LAIKH-tikh-kait"
                ),
                VocabularyItem(
                    id: "cn-voc-leichte-schulter",
                    germanTerm: "etwas auf die leichte Schulter nehmen",
                    englishMeaning: "to take something lightly",
                    level: .b2,
                    topic: .dailyLife,
                    partOfSpeech: .phrase,
                    article: nil,
                    pluralForm: nil,
                    infinitive: "auf die leichte Schulter nehmen",
                    commonVerbForms: "nimmt · nahm · hat genommen",
                    grammarNote: "Redewendung (+ Akkusativ)",
                    exampleGerman: "Wir könnten manche Pflichten ein bisschen mehr auf die leichte Schulter nehmen.",
                    exampleEnglish: "We could take some duties a little less seriously.",
                    phoneticHint: "owf dee LAIKH-teh SHOOL-ter nay-men"
                ),
                VocabularyItem(
                    id: "cn-voc-sichtweise",
                    germanTerm: "die Sichtweise",
                    englishMeaning: "point of view, perspective",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "die Sichtweisen",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Verständnis für andere Sichtweisen entwickeln",
                    exampleGerman: "Wie können wir unser Verständnis für andere Kulturen und deren Sichtweisen verbessern?",
                    exampleEnglish: "How can we improve our understanding of other cultures and their perspectives?",
                    phoneticHint: "ZIKHT-vai-zeh"
                ),
                VocabularyItem(
                    id: "cn-voc-austauschen",
                    germanTerm: "sich austauschen",
                    englishMeaning: "to exchange ideas / thoughts",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .verb,
                    article: nil,
                    pluralForm: nil,
                    infinitive: "sich austauschen",
                    commonVerbForms: "tauscht sich aus · tauschte sich aus · hat sich ausgetauscht",
                    grammarNote: "sich mit jemandem über (+ Akk.) austauschen",
                    exampleGerman: "Man kann sich mit Menschen aus anderen Ländern austauschen.",
                    exampleEnglish: "One can exchange ideas with people from other countries.",
                    phoneticHint: "OWS-tow-shen"
                ),
                VocabularyItem(
                    id: "cn-voc-auslandsaufenthalt",
                    germanTerm: "der Auslandsaufenthalt",
                    englishMeaning: "stay abroad",
                    level: .b2,
                    topic: .travel,
                    partOfSpeech: .noun,
                    article: "der",
                    pluralForm: "die Auslandsaufenthalte",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Compound: das Ausland + der Aufenthalt",
                    exampleGerman: "Außerdem sind Auslandsaufenthalte während des Studiums wertvoll.",
                    exampleEnglish: "In addition, stays abroad during university studies are valuable.",
                    phoneticHint: "OWS-lants-owf-ent-halt"
                ),
                VocabularyItem(
                    id: "cn-voc-offenheit",
                    germanTerm: "die Offenheit",
                    englishMeaning: "open-mindedness, openness",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "no plural",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Paired with 'die Neugier' (curiosity)",
                    exampleGerman: "Die Basis für interkulturelles Lernen sind Offenheit und Neugier.",
                    exampleEnglish: "The foundation for intercultural learning is openness and curiosity.",
                    phoneticHint: "OF-fen-hait"
                ),
                VocabularyItem(
                    id: "cn-voc-neugier",
                    germanTerm: "die Neugier",
                    englishMeaning: "curiosity",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "no plural",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Adjective: neugierig auf (+ Akkusativ)",
                    exampleGerman: "Ohne Neugier fehlt die Motivation, sich mit anderen Werten auseinanderzusetzen.",
                    exampleEnglish: "Without curiosity, the motivation to engage with other values is missing.",
                    phoneticHint: "NOY-geer"
                ),
                VocabularyItem(
                    id: "cn-voc-ethnozentrismus",
                    germanTerm: "der Ethnozentrismus",
                    englishMeaning: "ethnocentrism",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "der",
                    pluralForm: "no plural",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Gegenstück zu einer offenen interkulturellen Haltung",
                    exampleGerman: "Ethnozentrismus bedeutet, dass man die eigene Kultur für besser als andere Kulturen hält.",
                    exampleEnglish: "Ethnocentrism means considering one's own culture better than other cultures.",
                    phoneticHint: "et-no-tsen-TRIS-moos"
                ),
                VocabularyItem(
                    id: "cn-voc-horizont",
                    germanTerm: "der Horizont",
                    englishMeaning: "horizon",
                    level: .b2,
                    topic: .travel,
                    partOfSpeech: .noun,
                    article: "der",
                    pluralForm: "die Horizonte",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "den eigenen Horizont erweitern / öffnen",
                    exampleGerman: "Reisen hilft mir, meinen Horizont zu erweitern.",
                    exampleEnglish: "Travelling helps me broaden my horizons.",
                    phoneticHint: "ho-ri-TSONT"
                ),
                VocabularyItem(
                    id: "cn-voc-weltanschauung",
                    germanTerm: "die Weltanschauung",
                    englishMeaning: "worldview, philosophy of life",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "die Weltanschauungen",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "sich mit anderen Weltanschauungen auseinandersetzen",
                    exampleGerman: "Offenheit hilft uns, uns mit anderen Werten oder Weltanschauungen auseinanderzusetzen.",
                    exampleEnglish: "Openness helps us engage with other values or worldviews.",
                    phoneticHint: "VELT-an-show-oong"
                ),
                VocabularyItem(
                    id: "cn-voc-haltung",
                    germanTerm: "die Haltung",
                    englishMeaning: "attitude, mindset",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "die Haltungen",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Im Modell 'Kopf – Herz – Hände' steht das Herz für die Haltung",
                    exampleGerman: "Das Herz ist die Haltung, dass andere Dinge auch gut und spannend sein können.",
                    exampleEnglish: "The heart is the attitude that other things can also be good and exciting.",
                    phoneticHint: "HAL-toong"
                ),
                VocabularyItem(
                    id: "cn-voc-handlungskompetenz",
                    germanTerm: "die Handlungskompetenz",
                    englishMeaning: "ability to act, action competence",
                    level: .b2,
                    topic: .work,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "die Handlungskompetenzen",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Im Modell 'Kopf – Herz – Hände' stehen die Hände für die Handlungskompetenz",
                    exampleGerman: "Die Arme und Hände repräsentieren die interkulturelle Handlungskompetenz.",
                    exampleEnglish: "The arms and hands represent intercultural action competence.",
                    phoneticHint: "HAND-loongs-kom-peh-tents"
                ),
                VocabularyItem(
                    id: "cn-voc-denkmuster",
                    germanTerm: "das Denkmuster",
                    englishMeaning: "pattern of thinking",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "das",
                    pluralForm: "die Denkmuster",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "in stereotype Denkmuster verfallen (to fall into stereotypical patterns of thinking)",
                    exampleGerman: "Wie vermeiden wir, in stereotype Denkmuster zu verfallen?",
                    exampleEnglish: "How do we avoid falling into stereotypical patterns of thinking?",
                    phoneticHint: "DENK-moos-ter"
                ),
                VocabularyItem(
                    id: "cn-voc-klischee",
                    germanTerm: "das Klischee",
                    englishMeaning: "stereotype, cliché",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "das",
                    pluralForm: "die Klischees",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Compound: die Klischeevorstellung (stereotypical assumption)",
                    exampleGerman: "Es ist wichtig, sich eigener Klischees und Vorurteile bewusst zu sein.",
                    exampleEnglish: "It is important to be aware of one's own clichés and prejudices.",
                    phoneticHint: "klee-SHAY"
                ),
                VocabularyItem(
                    id: "cn-voc-hinterfragen",
                    germanTerm: "hinterfragen",
                    englishMeaning: "to question, scrutinize critically",
                    level: .b2,
                    topic: .work,
                    partOfSpeech: .verb,
                    article: nil,
                    pluralForm: nil,
                    infinitive: "hinterfragen",
                    commonVerbForms: "hinterfragt · hinterfragte · hat hinterfragt",
                    grammarNote: "Inseparable verb (stress on -fra-): hat hinterfragt",
                    exampleGerman: "Man sollte seine Klischeevorstellungen regelmäßig hinterfragen.",
                    exampleEnglish: "One should regularly question one's stereotypical assumptions.",
                    phoneticHint: "hin-ter-FRAH-gen"
                ),
                VocabularyItem(
                    id: "cn-voc-identitaet",
                    germanTerm: "die Identität",
                    englishMeaning: "identity",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "die Identitäten",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "die kulturelle Identität (cultural identity)",
                    exampleGerman: "Können wir sicherstellen, dass wir die kulturelle Identität anderer nicht verletzen?",
                    exampleEnglish: "Can we ensure that we do not offend the cultural identity of others?",
                    phoneticHint: "ee-den-ti-TAYT"
                ),
                VocabularyItem(
                    id: "cn-voc-aufeinander-zugehen",
                    germanTerm: "aufeinander zugehen",
                    englishMeaning: "to make an effort to understand each other / move towards each other",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .verb,
                    article: nil,
                    pluralForm: nil,
                    infinitive: "aufeinander zugehen",
                    commonVerbForms: "geht aufeinander zu · ging aufeinander zu · ist aufeinander zugegangen",
                    grammarNote: "ein Stück aufeinander zugehen",
                    exampleGerman: "Wenn beide Seiten ein Stück aufeinander zugehen, macht das einen Unterschied.",
                    exampleEnglish: "If both sides make an effort to move towards each other, it makes a difference.",
                    phoneticHint: "owf-ai-NAN-der TSOO-gay-en"
                ),
                VocabularyItem(
                    id: "cn-voc-wertesystem",
                    germanTerm: "das Wertesystem",
                    englishMeaning: "value system",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "das",
                    pluralForm: "die Wertesysteme",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "mit dem eigenen Wertesystem kollidieren (to conflict with one's own value system)",
                    exampleGerman: "Manchmal kollidieren Prinzipien stark mit dem eigenen Wertesystem.",
                    exampleEnglish: "Sometimes principles conflict strongly with one's own value system.",
                    phoneticHint: "VER-teh-züs-taym"
                ),
                VocabularyItem(
                    id: "cn-voc-beduerfnisse",
                    germanTerm: "die Bedürfnisse",
                    englishMeaning: "needs (singular: das Bedürfnis)",
                    level: .b2,
                    topic: .health,
                    partOfSpeech: .noun,
                    article: "das (Pl: die)",
                    pluralForm: "die Bedürfnisse",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "über eigene Bedürfnisse hinweggehen (to disregard one's own needs)",
                    exampleGerman: "Ich kann über meine eigenen Bedürfnisse trotzdem nicht komplett hinweggehen.",
                    exampleEnglish: "I still cannot completely disregard my own needs.",
                    phoneticHint: "beh-DÜRF-nis-seh"
                )
            ]
        ),

        // 2. 29 NOV 2026 CLASS NOTE — B1/B2 German E-Mail: Tipps zum Leben und Arbeiten in Indien (~150 Wörter)
        ClassNoteSession(
            id: "classnote-2026-11-29",
            dateISO: "2026-11-29",
            displayDateLabel: "29 Nov 2026",
            courseTitle: "B1/B2 E-Mail: Leben und Arbeiten in Indien",
            subtitle: "Muster-E-Mail (ca. 150 Wörter), Redemittel, Konnektoren & Wortschatz",
            level: .b1,
            teacherOrSourceTag: "Schriftlicher Ausdruck · B1/B2 E-Mail (~150 Wörter)",
            listeningSection: ClassNoteListeningSection(
                title: "B1/B2 E-Mail: Tipps für eine neue Stelle in Indien",
                audioFileName: "",
                summaryNote: "Compare the complete B1/B2 German email and English translation paragraph-by-paragraph, or tap Play to listen to the German email with on-device speech synthesis.",
                parallelTranscript: [
                    ParallelTranscriptPair(
                        id: "nov29-turn-1",
                        turnNumber: 1,
                        speakerGerman: "Anrede & Einleitung",
                        speakerEnglish: "Greeting & Introduction",
                        germanParagraphs: [
                            "Liebe/r [Name],",
                            "es freut mich sehr, dass du eine Stelle in Indien gefunden hast. Ich finde es toll, dass du für ein paar Jahre in meinem Heimatland leben und arbeiten möchtest. Gerne gebe ich dir ein paar Tipps."
                        ],
                        englishParagraphs: [
                            "Dear [Name],",
                            "I'm very happy that you have found a job in India. I think it's great that you want to live and work in my home country for a few years. I'd be happy to give you some tips."
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "nov29-turn-2",
                        turnNumber: 2,
                        speakerGerman: "Vorbereitung (Visum & Kosten)",
                        speakerEnglish: "Preparation (Visa & Costs)",
                        germanParagraphs: [
                            "Zunächst solltest du dich rechtzeitig um ein Visum und eine Krankenversicherung kümmern. Außerdem wäre es sinnvoll, dich über die Lebenshaltungskosten und die Kultur zu informieren."
                        ],
                        englishParagraphs: [
                            "First, you should take care of your visa and health insurance in good time. It would also be useful to learn about the cost of living and the culture."
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "nov29-turn-3",
                        turnNumber: 3,
                        speakerGerman: "Wohnung, Alltag & Verkehr",
                        speakerEnglish: "Housing, Daily Life & Traffic",
                        germanParagraphs: [
                            "Bei der Wohnungssuche empfehle ich dir, eine Wohnung in der Nähe deines Arbeitsplatzes zu suchen. So kannst du viel Zeit sparen.",
                            "Zum Einkaufen gibt es sowohl große Supermärkte als auch kleine Geschäfte. Das Essen in Restaurants ist meistens günstiger als in Deutschland.",
                            "Allerdings solltest du vorsichtig mit dem Straßenverkehr sein, da er oft sehr chaotisch ist. Öffentliche Verkehrsmittel wie Busse und Züge sind preiswert."
                        ],
                        englishParagraphs: [
                            "When looking for an apartment, I recommend finding one close to your workplace. This way, you can save a lot of time.",
                            "For shopping, there are both large supermarkets and small shops. Eating in restaurants is usually cheaper than in Germany.",
                            "However, you should be careful with the traffic because it is often very chaotic. Public transport such as buses and trains is inexpensive."
                        ]
                    ),
                    ParallelTranscriptPair(
                        id: "nov29-turn-4",
                        turnNumber: 4,
                        speakerGerman: "Kontakte, Arbeitsplatz & Schluss",
                        speakerEnglish: "Contacts, Workplace & Closing",
                        germanParagraphs: [
                            "Um neue Kontakte zu knüpfen, kannst du Kollegen treffen oder an Freizeitaktivitäten teilnehmen. Am Arbeitsplatz sind Pünktlichkeit, Respekt und Teamarbeit wichtig.",
                            "Ich hoffe, meine Tipps helfen dir. Wenn du noch Fragen hast, kannst du mich jederzeit fragen.",
                            "Viele Grüße\n[Dein Name]"
                        ],
                        englishParagraphs: [
                            "To make new contacts, you can meet colleagues or participate in leisure activities. At work, punctuality, respect and teamwork are important.",
                            "I hope my tips help you. If you have any questions, you can ask me anytime.",
                            "Best wishes,\n[Your Name]"
                        ]
                    )
                ],
                studyGuide: ClassNoteStudyGuide(
                    summaryTitle: "B1/B2 Writing Task Breakdown & Exam Tip",
                    summaryPoints: [
                        "1. Einleitung: Freude ausdrücken & Hilfe anbieten (es freut mich sehr, dass … / Gerne gebe ich dir ein paar Tipps).",
                        "2. Vorbereitung: Visum, Krankenversicherung, Lebenshaltungskosten & Kultur (Zunächst solltest du … / Außerdem wäre es sinnvoll …).",
                        "3. Wohnen & Alltag: Wohnung in der Nähe des Arbeitsplatzes, Einkaufen (sowohl … als auch), Restaurants & Straßenverkehr.",
                        "4. Soziales & Beruf: Kontakte knüpfen (Um … zu …), Pünktlichkeit, Respekt & Teamarbeit.",
                        "5. Schluss & Grußformel: Hilfsangebot & Viele Grüße."
                    ],
                    summaryConclusion: "Exam tip: For this type of B1/B2 writing task, remember to cover all the points mentioned in the question, use connectors (zunächst, außerdem, allerdings, deshalb) and finish with an appropriate greeting.",
                    keyExpressions: [
                        ClassNoteExpressionNote(
                            germanExpression: "Zunächst solltest du ...",
                            englishMeaning: "First, you should ...",
                            exampleGerman: "Zunächst solltest du dich rechtzeitig um ein Visum und eine Krankenversicherung kümmern.",
                            exampleEnglish: "First, you should take care of your visa and health insurance in good time."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Außerdem wäre es sinnvoll, ... zu ...",
                            englishMeaning: "Furthermore, it would be sensible / useful to ...",
                            exampleGerman: "Außerdem wäre es sinnvoll, dich über die Lebenshaltungskosten und die Kultur zu informieren.",
                            exampleEnglish: "It would also be useful to learn about the cost of living and the culture."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Ich empfehle dir, ... zu ...",
                            englishMeaning: "I recommend that you ...",
                            exampleGerman: "Bei der Wohnungssuche empfehle ich dir, eine Wohnung in der Nähe deines Arbeitsplatzes zu suchen.",
                            exampleEnglish: "When looking for an apartment, I recommend finding one close to your workplace."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Allerdings solltest du beachten, dass ... / vorsichtig sein",
                            englishMeaning: "However, you should bear in mind that ... / be careful",
                            exampleGerman: "Allerdings solltest du vorsichtig mit dem Straßenverkehr sein, da er oft sehr chaotisch ist.",
                            exampleEnglish: "However, you should be careful with the traffic because it is often very chaotic."
                        ),
                        ClassNoteExpressionNote(
                            germanExpression: "Um neue Kontakte zu knüpfen, kannst du ...",
                            englishMeaning: "To make new contacts, you can ...",
                            exampleGerman: "Um neue Kontakte zu knüpfen, kannst du Kollegen treffen oder an Freizeitaktivitäten teilnehmen.",
                            exampleEnglish: "To make new contacts, you can meet colleagues or participate in leisure activities."
                        )
                    ],
                    competenceLevels: [
                        InterculturalCompetenceLevel(
                            emoji: "✉️",
                            symbolTitle: "1. Struktur & Leitpunkte (Content Points)",
                            descriptionEnglish: "Address every prompt bullet point in clear paragraphs (~150 words) with an appropriate greeting and sign-off.",
                            exampleEnglish: "Liebe/r [Name] ... Viele Grüße [Dein Name]"
                        ),
                        InterculturalCompetenceLevel(
                            emoji: "🔗",
                            symbolTitle: "2. Konnektoren (Connectors)",
                            descriptionEnglish: "Link sentences smoothly using B1/B2 connectors and two-part conjunctions.",
                            exampleEnglish: "zunächst, außerdem, sowohl ... als auch, allerdings, da, deshalb, um ... zu"
                        ),
                        InterculturalCompetenceLevel(
                            emoji: "🎯",
                            symbolTitle: "3. Ratschläge im Konjunktiv II (Polite Advice)",
                            descriptionEnglish: "Use 'solltest', 'wäre es sinnvoll', and 'ich empfehle dir' to give natural, polite recommendations.",
                            exampleEnglish: "Zunächst solltest du ... / Außerdem wäre es sinnvoll, ..."
                        )
                    ],
                    speakingQuestions: [
                        B2SpeakingQAItem(
                            id: "nov29-qa-1",
                            questionGerman: "1. Was sollte man vor dem Umzug nach Indien zuerst organisieren?",
                            answerGerman: "Zunächst sollte man sich rechtzeitig um ein Visum und eine Krankenversicherung kümmern und sich über die Lebenshaltungskosten informieren.",
                            answerEnglish: "First, one should take care of a visa and health insurance in good time and learn about the cost of living."
                        ),
                        B2SpeakingQAItem(
                            id: "nov29-qa-2",
                            questionGerman: "2. Welchen Tipp gibst du für die Wohnungssuche?",
                            answerGerman: "Bei der Wohnungssuche empfehle ich, eine Wohnung in der Nähe des Arbeitsplatzes zu suchen, damit man im Alltag viel Zeit sparen kann.",
                            answerEnglish: "When looking for an apartment, I recommend finding one close to the workplace so that you can save a lot of time."
                        ),
                        B2SpeakingQAItem(
                            id: "nov29-qa-3",
                            questionGerman: "3. Wie kann man in einem neuen Land schnell Kontakte knüpfen?",
                            answerGerman: "Um neue Kontakte zu knüpfen, kann man sich mit Kollegen treffen oder an verschiedenen Freizeitaktivitäten teilnehmen.",
                            answerEnglish: "To make new contacts, one can meet up with colleagues or participate in various leisure activities."
                        )
                    ]
                ),
                userTranscriptGerman: "",
                userTranslationEnglish: "",
                comprehensionQuestions: [
                    ListeningQuestion(
                        id: "nov29-lq-1",
                        kind: .mainIdea,
                        prompt: "Warum empfiehlt der Autor / die Autorin, eine Wohnung in der Nähe des Arbeitsplatzes zu suchen?",
                        sentenceWithBlank: nil,
                        options: [
                            "Damit man viel Zeit spart, da der Straßenverkehr oft sehr chaotisch ist",
                            "Weil es außerhalb der Stadt keine Supermärkte gibt",
                            "Weil Busse und Züge in Indien sehr teuer sind"
                        ],
                        correctAnswer: "Damit man viel Zeit spart, da der Straßenverkehr oft sehr chaotisch ist",
                        explanation: "In der E-Mail heißt es: „Bei der Wohnungssuche empfehle ich dir, eine Wohnung in der Nähe deines Arbeitsplatzes zu suchen. So kannst du viel Zeit sparen.“"
                    ),
                    ListeningQuestion(
                        id: "nov29-lq-2",
                        kind: .fillInBlank,
                        prompt: "Ergänze die feste Nomen-Verb-Verbindung aus der E-Mail („to make new contacts“):",
                        sentenceWithBlank: "Um neue Kontakte zu ______, kannst du Kollegen treffen oder an Freizeitaktivitäten teilnehmen.",
                        options: ["knüpfen", "sparen", "kümmern", "informieren"],
                        correctAnswer: "knüpfen",
                        explanation: "„Kontakte knüpfen“ ist die feste B1/B2-Verbindung für 'to make contacts / build a network'."
                    )
                ]
            ),
            readingPassage: ReadingPassage(
                id: "cn-read-2026-11-29",
                titleGerman: "Muster-E-Mail: Tipps für das Leben und Arbeiten in Indien (ca. 150 Wörter)",
                titleEnglish: "Model Email: Tips for Living and Working in India (~150 Words)",
                level: .b1,
                format: .article,
                topic: "Schriftlicher Ausdruck · B1/B2",
                estimatedMinutes: 4,
                summaryEnglish: "Tap any German word in the model email below to inspect its grammar, article/plural, verb forms, and example sentence.",
                paragraphs: [
                    ReadingParagraph(
                        id: "nov29-p1",
                        speaker: "Einleitung",
                        germanText: "Liebe/r [Name], es freut mich sehr, dass du eine Stelle in Indien gefunden hast. Ich finde es toll, dass du für ein paar Jahre in meinem Heimatland leben und arbeiten möchtest. Gerne gebe ich dir ein paar Tipps.",
                        englishTranslation: "Dear [Name], I'm very happy that you have found a job in India. I think it's great that you want to live and work in my home country for a few years. I'd be happy to give you some tips."
                    ),
                    ReadingParagraph(
                        id: "nov29-p2",
                        speaker: "Vorbereitung",
                        germanText: "Zunächst solltest du dich rechtzeitig um ein Visum und eine Krankenversicherung kümmern. Außerdem wäre es sinnvoll, dich über die Lebenshaltungskosten und die Kultur zu informieren.",
                        englishTranslation: "First, you should take care of your visa and health insurance in good time. It would also be useful to learn about the cost of living and the culture."
                    ),
                    ReadingParagraph(
                        id: "nov29-p3",
                        speaker: "Wohnen & Alltag",
                        germanText: "Bei der Wohnungssuche empfehle ich dir, eine Wohnung in der Nähe deines Arbeitsplatzes zu suchen. So kannst du viel Zeit sparen. Zum Einkaufen gibt es sowohl große Supermärkte als auch kleine Geschäfte. Das Essen in Restaurants ist meistens günstiger als in Deutschland. Allerdings solltest du vorsichtig mit dem Straßenverkehr sein, da er oft sehr chaotisch ist. Öffentliche Verkehrsmittel wie Busse und Züge sind preiswert.",
                        englishTranslation: "When looking for an apartment, I recommend finding one close to your workplace. This way, you can save a lot of time. For shopping, there are both large supermarkets and small shops. Eating in restaurants is usually cheaper than in Germany. However, you should be careful with the traffic because it is often very chaotic. Public transport such as buses and trains is inexpensive."
                    ),
                    ReadingParagraph(
                        id: "nov29-p4",
                        speaker: "Beruf & Schluss",
                        germanText: "Um neue Kontakte zu knüpfen, kannst du Kollegen treffen oder an Freizeitaktivitäten teilnehmen. Am Arbeitsplatz sind Pünktlichkeit, Respekt und Teamarbeit wichtig. Ich hoffe, meine Tipps helfen dir. Wenn du noch Fragen hast, kannst du mich jederzeit fragen. Viele Grüße [Dein Name]",
                        englishTranslation: "To make new contacts, you can meet colleagues or participate in leisure activities. At work, punctuality, respect and teamwork are important. I hope my tips help you. If you have any questions, you can ask me anytime. Best wishes, [Your Name]"
                    )
                ],
                glossary: [
                    "rechtzeitig": WordGlossaryEntry(
                        normalizedKey: "rechtzeitig",
                        surfaceWord: "rechtzeitig",
                        lemma: "rechtzeitig",
                        partOfSpeech: "Adjective / Adverb",
                        englishMeaning: "in good time, on time, early enough",
                        article: nil,
                        pluralForm: nil,
                        verbForms: nil,
                        exampleGerman: "Zunächst solltest du dich rechtzeitig um ein Visum kümmern.",
                        exampleEnglish: "First, you should take care of a visa in good time."
                    ),
                    "krankenversicherung": WordGlossaryEntry(
                        normalizedKey: "krankenversicherung",
                        surfaceWord: "Krankenversicherung",
                        lemma: "die Krankenversicherung",
                        partOfSpeech: "Noun",
                        englishMeaning: "health insurance",
                        article: "die",
                        pluralForm: "die Krankenversicherungen",
                        verbForms: nil,
                        exampleGerman: "Für den Aufenthalt im Ausland braucht man eine gute Krankenversicherung.",
                        exampleEnglish: "For a stay abroad you need good health insurance."
                    ),
                    "lebenshaltungskosten": WordGlossaryEntry(
                        normalizedKey: "lebenshaltungskosten",
                        surfaceWord: "Lebenshaltungskosten",
                        lemma: "die Lebenshaltungskosten",
                        partOfSpeech: "Noun (Plural)",
                        englishMeaning: "cost of living",
                        article: "die (Plural)",
                        pluralForm: "die Lebenshaltungskosten",
                        verbForms: nil,
                        exampleGerman: "Es wäre sinnvoll, sich vorab über die Lebenshaltungskosten zu informieren.",
                        exampleEnglish: "It would be sensible to learn about the cost of living in advance."
                    ),
                    "wohnungssuche": WordGlossaryEntry(
                        normalizedKey: "wohnungssuche",
                        surfaceWord: "Wohnungssuche",
                        lemma: "die Wohnungssuche",
                        partOfSpeech: "Noun",
                        englishMeaning: "apartment hunting, search for housing",
                        article: "die",
                        pluralForm: "no plural",
                        verbForms: nil,
                        exampleGerman: "Bei der Wohnungssuche empfehle ich dir ein Zimmer in der Nähe der Arbeit.",
                        exampleEnglish: "When looking for an apartment, I recommend a place near work."
                    ),
                    "straßenverkehr": WordGlossaryEntry(
                        normalizedKey: "straßenverkehr",
                        surfaceWord: "Straßenverkehr",
                        lemma: "der Straßenverkehr",
                        partOfSpeech: "Noun",
                        englishMeaning: "road traffic",
                        article: "der",
                        pluralForm: "no plural",
                        verbForms: nil,
                        exampleGerman: "Allerdings solltest du vorsichtig mit dem Straßenverkehr sein.",
                        exampleEnglish: "However, you should be careful with the road traffic."
                    ),
                    "preiswert": WordGlossaryEntry(
                        normalizedKey: "preiswert",
                        surfaceWord: "preiswert",
                        lemma: "preiswert",
                        partOfSpeech: "Adjective",
                        englishMeaning: "inexpensive, good value for money",
                        article: nil,
                        pluralForm: nil,
                        verbForms: nil,
                        exampleGerman: "Öffentliche Verkehrsmittel wie Busse und Züge sind preiswert.",
                        exampleEnglish: "Public transport such as buses and trains is inexpensive."
                    ),
                    "knüpfen": WordGlossaryEntry(
                        normalizedKey: "knüpfen",
                        surfaceWord: "knüpfen",
                        lemma: "Kontakte knüpfen",
                        partOfSpeech: "Verb / Collocation",
                        englishMeaning: "to make contacts, establish connections",
                        article: nil,
                        pluralForm: nil,
                        verbForms: "knüpft · knüpfte · hat geknüpft",
                        exampleGerman: "Beim Sport kann man leicht neue Kontakte knüpfen.",
                        exampleEnglish: "Doing sports makes it easy to make new contacts."
                    ),
                    "teamarbeit": WordGlossaryEntry(
                        normalizedKey: "teamarbeit",
                        surfaceWord: "Teamarbeit",
                        lemma: "die Teamarbeit",
                        partOfSpeech: "Noun",
                        englishMeaning: "teamwork",
                        article: "die",
                        pluralForm: "no plural",
                        verbForms: nil,
                        exampleGerman: "Am Arbeitsplatz sind Pünktlichkeit, Respekt und Teamarbeit wichtig.",
                        exampleEnglish: "At the workplace, punctuality, respect, and teamwork are important."
                    )
                ],
                questions: [
                    ReadingComprehensionQuestion(
                        id: "nov29-rq1",
                        prompt: "What does the email say about shopping and eating out in India?",
                        options: [
                            "There are both large supermarkets and small shops, and restaurants are usually cheaper than in Germany",
                            "There are only small markets, and restaurants are much more expensive than in Europe",
                            "Public transport is expensive, so you need a car for shopping"
                        ],
                        correctIndex: 0,
                        explanation: "Paragraph 3 states: 'Zum Einkaufen gibt es sowohl große Supermärkte als auch kleine Geschäfte. Das Essen in Restaurants ist meistens günstiger als in Deutschland.'"
                    ),
                    ReadingComprehensionQuestion(
                        id: "nov29-rq2",
                        prompt: "Which three qualities are highlighted as important at the workplace?",
                        options: [
                            "Punctuality, respect, and teamwork ('Pünktlichkeit, Respekt und Teamarbeit')",
                            "Overtime, business travel, and working on weekends",
                            "Formal dress codes, individual competition, and silence"
                        ],
                        correctIndex: 0,
                        explanation: "Paragraph 4 notes: 'Am Arbeitsplatz sind Pünktlichkeit, Respekt und Teamarbeit wichtig.'"
                    )
                ],
                sourceStatus: .bundledOffline
            ),
            quizQuestions: [
                QuizQuestion(
                    id: "nov29-quiz-1",
                    skill: .grammar,
                    level: .b1,
                    type: .fillInBlank,
                    prompt: "Wähle die richtige Präposition für „sich kümmern“:",
                    contextGerman: "Zunächst solltest du dich rechtzeitig ______ ein Visum und eine Krankenversicherung kümmern.",
                    options: ["um", "über", "für", "auf"],
                    correctOption: "um",
                    optionExplanations: [
                        "um": "Correct! 'sich kümmern um (+ Akkusativ)' means 'to take care of something'.",
                        "über": "Incorrect: 'über (+ Akk.)' pairs with 'sich informieren über' or 'sich freuen über', not 'sich kümmern'.",
                        "für": "Incorrect: 'für' pairs with 'sich interessieren für'.",
                        "auf": "Incorrect: 'auf' pairs with 'sich vorbereiten auf'."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "Memorize the two reflexive pairs from paragraph 2 together: sich kümmern um (+ Akk.) vs. sich informieren über (+ Akk.).",
                    grammarRuleTag: "Verben mit Präpositionen"
                ),
                QuizQuestion(
                    id: "nov29-quiz-2",
                    skill: .vocabulary,
                    level: .b1,
                    type: .matching,
                    prompt: "Ordne den wichtigen Wortschatz aus der E-Mail den englischen Bedeutungen zu:",
                    contextGerman: nil,
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [
                        MatchingPair(german: "die Lebenshaltungskosten", english: "cost of living"),
                        MatchingPair(german: "rechtzeitig", english: "in good time"),
                        MatchingPair(german: "Kontakte knüpfen", english: "to make contacts"),
                        MatchingPair(german: "preiswert", english: "inexpensive")
                    ],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "These four expressions are high-utility B1/B2 vocabulary items for any relocation or advice email.",
                    grammarRuleTag: "E-Mail Wortschatz (Leben & Arbeiten)"
                ),
                QuizQuestion(
                    id: "nov29-quiz-3",
                    skill: .grammar,
                    level: .b2,
                    type: .multipleChoice,
                    prompt: "Welcher zweiteilige Konnektor drückt aus, dass es große Supermärkte UND kleine Geschäfte gibt („both … and …“)?",
                    contextGerman: "Zum Einkaufen gibt es ______ große Supermärkte ______ kleine Geschäfte.",
                    options: [
                        "sowohl … als auch",
                        "entweder … oder",
                        "weder … noch",
                        "je … desto"
                    ],
                    correctOption: "sowohl … als auch",
                    optionExplanations: [
                        "sowohl … als auch": "Correct! 'sowohl A als auch B' means 'both A and B'.",
                        "entweder … oder": "Incorrect: 'entweder ... oder' means 'either ... or'.",
                        "weder … noch": "Incorrect: 'weder ... noch' means 'neither ... nor'.",
                        "je … desto": "Incorrect: 'je ... desto' is used with comparatives ('the more ... the more')."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "Using two-part connectors like 'sowohl ... als auch' boosts your B1/B2 writing score significantly.",
                    grammarRuleTag: "Zweiteilige Konnektoren"
                ),
                QuizQuestion(
                    id: "nov29-quiz-4",
                    skill: .grammar,
                    level: .b1,
                    type: .sentenceOrdering,
                    prompt: "Bilde den Finalsatz mit „um … zu“ aus der E-Mail:",
                    contextGerman: "English: To make new contacts, you can meet colleagues.",
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [],
                    scrambledTokens: ["Um", "neue", "Kontakte", "zu", "knüpfen,", "kannst", "du", "Kollegen", "treffen."],
                    correctOrderedSentence: "Um neue Kontakte zu knüpfen, kannst du Kollegen treffen.",
                    generalExplanation: "When a sentence begins with an 'Um ... zu' purpose clause, the main clause immediately follows the comma with the conjugated verb ('kannst') in first position right after the comma.",
                    grammarRuleTag: "Finalsätze (Um … zu)"
                )
            ],
            vocabularyItems: [
                VocabularyItem(
                    id: "nov29-voc-1",
                    germanTerm: "sich um etwas kümmern",
                    englishMeaning: "to take care of something",
                    level: .b1,
                    topic: .dailyLife,
                    partOfSpeech: .verb,
                    article: nil,
                    pluralForm: nil,
                    infinitive: "sich kümmern um",
                    commonVerbForms: "kümmert sich · kümmerte sich · hat sich gekümmert",
                    grammarNote: "Reflexive verb + um (+ Akkusativ)",
                    exampleGerman: "Zunächst solltest du dich rechtzeitig um ein Visum und eine Krankenversicherung kümmern.",
                    exampleEnglish: "First, you should take care of your visa and health insurance in good time.",
                    phoneticHint: "zikh oom ET-vas KÜM-mern"
                ),
                VocabularyItem(
                    id: "nov29-voc-2",
                    germanTerm: "rechtzeitig",
                    englishMeaning: "in good time, on time",
                    level: .b1,
                    topic: .work,
                    partOfSpeech: .adjective,
                    article: nil,
                    pluralForm: nil,
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Used as adjective or adverb for doing something before a deadline",
                    exampleGerman: "Bitte bewirb dich rechtzeitig um das Visum.",
                    exampleEnglish: "Please apply for the visa in good time.",
                    phoneticHint: "REKHT-tsai-tikh"
                ),
                VocabularyItem(
                    id: "nov29-voc-3",
                    germanTerm: "die Krankenversicherung",
                    englishMeaning: "health insurance",
                    level: .b1,
                    topic: .health,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "die Krankenversicherungen",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "eine Krankenversicherung abschließen (to take out health insurance)",
                    exampleGerman: "Vor der Abreise solltest du eine internationale Krankenversicherung abschließen.",
                    exampleEnglish: "Before departure you should take out international health insurance.",
                    phoneticHint: "KRAN-ken-fer-zi-khe-roong"
                ),
                VocabularyItem(
                    id: "nov29-voc-4",
                    germanTerm: "die Lebenshaltungskosten",
                    englishMeaning: "cost of living",
                    level: .b2,
                    topic: .dailyLife,
                    partOfSpeech: .noun,
                    article: "die (Plural)",
                    pluralForm: "die Lebenshaltungskosten",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Used in plural; sich über die Lebenshaltungskosten informieren",
                    exampleGerman: "Außerdem wäre es sinnvoll, dich über die Lebenshaltungskosten und die Kultur zu informieren.",
                    exampleEnglish: "It would also be useful to learn about the cost of living and the culture.",
                    phoneticHint: "LAY-bens-hal-toongs-kos-ten"
                ),
                VocabularyItem(
                    id: "nov29-voc-5",
                    germanTerm: "die Wohnungssuche",
                    englishMeaning: "apartment hunting, search for housing",
                    level: .b1,
                    topic: .dailyLife,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "no plural",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "bei der Wohnungssuche (when looking for an apartment)",
                    exampleGerman: "Bei der Wohnungssuche empfehle ich dir, eine Wohnung in der Nähe deines Arbeitsplatzes zu suchen.",
                    exampleEnglish: "When looking for an apartment, I recommend finding one close to your workplace.",
                    phoneticHint: "VOH-noongs-zoo-kheh"
                ),
                VocabularyItem(
                    id: "nov29-voc-6",
                    germanTerm: "in der Nähe",
                    englishMeaning: "nearby, close to (+ Genitiv or von + Dativ)",
                    level: .b1,
                    topic: .dailyLife,
                    partOfSpeech: .phrase,
                    article: nil,
                    pluralForm: nil,
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "in der Nähe deines Arbeitsplatzes / in der Nähe vom Bahnhof",
                    exampleGerman: "Eine Wohnung in der Nähe deines Arbeitsplatzes spart jeden Tag viel Zeit.",
                    exampleEnglish: "An apartment close to your workplace saves a lot of time every day.",
                    phoneticHint: "in der NAY-eh"
                ),
                VocabularyItem(
                    id: "nov29-voc-7",
                    germanTerm: "vorsichtig sein",
                    englishMeaning: "to be careful",
                    level: .b1,
                    topic: .travel,
                    partOfSpeech: .phrase,
                    article: nil,
                    pluralForm: nil,
                    infinitive: "vorsichtig sein",
                    commonVerbForms: "ist vorsichtig · war vorsichtig · ist vorsichtig gewesen",
                    grammarNote: "vorsichtig sein mit (+ Dativ)",
                    exampleGerman: "Allerdings solltest du vorsichtig mit dem Straßenverkehr sein, da er oft sehr chaotisch ist.",
                    exampleEnglish: "However, you should be careful with the traffic because it is often very chaotic.",
                    phoneticHint: "FOR-zikh-tikh zain"
                ),
                VocabularyItem(
                    id: "nov29-voc-8",
                    germanTerm: "der Straßenverkehr",
                    englishMeaning: "road traffic",
                    level: .b1,
                    topic: .travel,
                    partOfSpeech: .noun,
                    article: "der",
                    pluralForm: "no plural",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "im Straßenverkehr aufpassen",
                    exampleGerman: "Der Straßenverkehr in großen Städten ist am Anfang oft ungewohnt.",
                    exampleEnglish: "Road traffic in large cities is often unfamiliar at first.",
                    phoneticHint: "SHTRAH-sen-fer-kehr"
                ),
                VocabularyItem(
                    id: "nov29-voc-9",
                    germanTerm: "preiswert",
                    englishMeaning: "inexpensive, reasonably priced",
                    level: .b1,
                    topic: .dailyLife,
                    partOfSpeech: .adjective,
                    article: nil,
                    pluralForm: nil,
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Synonyms: günstig, bezahlbar",
                    exampleGerman: "Öffentliche Verkehrsmittel wie Busse und Züge sind preiswert.",
                    exampleEnglish: "Public transport such as buses and trains is inexpensive.",
                    phoneticHint: "PRAIS-vehrt"
                ),
                VocabularyItem(
                    id: "nov29-voc-10",
                    germanTerm: "Kontakte knüpfen",
                    englishMeaning: "to make contacts, build connections",
                    level: .b2,
                    topic: .relationships,
                    partOfSpeech: .phrase,
                    article: nil,
                    pluralForm: nil,
                    infinitive: "Kontakte knüpfen",
                    commonVerbForms: "knüpft Kontakte · knüpfte Kontakte · hat Kontakte geknüpft",
                    grammarNote: "B2 Nomen-Verb-Verbindung: neue Kontakte knüpfen",
                    exampleGerman: "Um neue Kontakte zu knüpfen, kannst du Kollegen treffen oder an Freizeitaktivitäten teilnehmen.",
                    exampleEnglish: "To make new contacts, you can meet colleagues or participate in leisure activities.",
                    phoneticHint: "kon-TAK-teh KNÜP-fen"
                ),
                VocabularyItem(
                    id: "nov29-voc-11",
                    germanTerm: "die Freizeitaktivitäten",
                    englishMeaning: "leisure activities",
                    level: .b1,
                    topic: .relationships,
                    partOfSpeech: .noun,
                    article: "die (Plural)",
                    pluralForm: "die Freizeitaktivitäten",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "an Freizeitaktivitäten teilnehmen (+ Dativ)",
                    exampleGerman: "Über gemeinsame Freizeitaktivitäten lernt man schnell neue Freunde kennen.",
                    exampleEnglish: "Through shared leisure activities you quickly meet new friends.",
                    phoneticHint: "FRAI-tsait-ak-ti-vi-tay-ten"
                ),
                VocabularyItem(
                    id: "nov29-voc-12",
                    germanTerm: "die Teamarbeit",
                    englishMeaning: "teamwork",
                    level: .b1,
                    topic: .work,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "no plural",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Pünktlichkeit, Respekt und Teamarbeit",
                    exampleGerman: "Am Arbeitsplatz sind Pünktlichkeit, Respekt und Teamarbeit wichtig.",
                    exampleEnglish: "At work, punctuality, respect, and teamwork are important.",
                    phoneticHint: "TEEM-ar-bait"
                )
            ]
        )
    ]

    // MARK: - Word Lookup Helper (Across Passage Glossaries, SQLite/Sample Vocabulary, and Fallback Dictionary)

    static func lookupWord(_ rawWord: String, in passage: ReadingPassage? = nil) -> WordGlossaryEntry {
        let key = normalizeToken(rawWord)
        let cleanedSurface = rawWord.trimmingCharacters(in: CharacterSet.punctuationCharacters.union(.whitespacesAndNewlines))

        if let passage = passage, let entry = passage.glossary[key] {
            return entry
        }

        for item in readingPassages {
            if let entry = item.glossary[key] {
                return entry
            }
        }

        if let extra = extraWordLookup[key] {
            return extra
        }

        if let vocabMatch = vocabularyItems.first(where: {
            normalizeToken($0.germanTerm).contains(key) || key.contains(normalizeToken($0.germanTerm.replacingOccurrences(of: "der ", with: "").replacingOccurrences(of: "die ", with: "").replacingOccurrences(of: "das ", with: "")))
        }) {
            return WordGlossaryEntry(
                normalizedKey: key,
                surfaceWord: cleanedSurface,
                lemma: vocabMatch.germanTerm,
                partOfSpeech: vocabMatch.partOfSpeech.rawValue,
                englishMeaning: vocabMatch.englishMeaning,
                article: vocabMatch.article,
                pluralForm: vocabMatch.pluralForm,
                verbForms: vocabMatch.commonVerbForms,
                exampleGerman: vocabMatch.exampleGerman,
                exampleEnglish: vocabMatch.exampleEnglish
            )
        }

        let commonFunctionWords: [String: (String, String, String, String)] = [
            "in": ("Preposition", "in, into (+ Dat. for location / + Akk. for motion)", "Wir arbeiten heute in einer kleinen Gruppe.", "We are working in a small group today."),
            "und": ("Conjunction", "and", "Ich trinke morgens Kaffee und lese die Nachrichten.", "I drink coffee in the morning and read the news."),
            "mit": ("Preposition", "with (+ Dativ)", "Sie fährt jeden Tag mit der U-Bahn.", "She takes the subway every day."),
            "für": ("Preposition", "for (+ Akkusativ)", "Das Paket ist für unseren Nachbarn.", "The parcel is for our neighbor."),
            "auf": ("Preposition", "on, upon, at (+ Dat. / Akk.)", "Das Buch liegt auf dem Schreibtisch.", "The book is lying on the desk."),
            "von": ("Preposition", "from, of, by (+ Dativ)", "Von Montag bis Donnerstag ist das Büro geöffnet.", "The office is open from Monday to Thursday."),
            "seit": ("Preposition / Conjunction", "since, for (a period of time, + Dativ)", "Seit einem halben Jahr testen wir das neue Modell.", "We have been testing the new model for six months."),
            "während": ("Conjunction / Preposition", "while, whereas (conj.) / during (+ Gen.)", "Während die anderen schliefen, las er im Speisewagen.", "While the others slept, he read in the dining car."),
            "trotz": ("Preposition", "despite, in spite of (+ Genitiv)", "Trotz der Verspätung erreichten wir den Anschluss.", "Despite the delay, we caught the connection."),
            "wegen": ("Preposition", "because of, due to (+ Genitiv)", "Wegen einer Weichenstörung hielt der Zug an.", "Because of a track switch fault, the train stopped.")
        ]

        if let fn = commonFunctionWords[key] {
            return WordGlossaryEntry(
                normalizedKey: key,
                surfaceWord: cleanedSurface,
                lemma: cleanedSurface.lowercased(),
                partOfSpeech: fn.0,
                englishMeaning: fn.1,
                article: nil,
                pluralForm: nil,
                verbForms: nil,
                exampleGerman: fn.2,
                exampleEnglish: fn.3
            )
        }

        return WordGlossaryEntry(
            normalizedKey: key,
            surfaceWord: cleanedSurface,
            lemma: cleanedSurface,
            partOfSpeech: "German Context Word",
            englishMeaning: "Contextual form in this passage (tap 'Show English translation' on the paragraph to compare the full sentence meaning).",
            article: nil,
            pluralForm: nil,
            verbForms: nil,
            exampleGerman: "Im Kontext: „\(cleanedSurface)“ wird hier im B1–B2 Lesetext verwendet.",
            exampleEnglish: "In context: '\(cleanedSurface)' is used here within the B1–B2 reading passage."
        )
    }
}
