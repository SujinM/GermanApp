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

    // MARK: - 5. Class Notes Arranged by Date (Including Today's Note with 10_erkundungen_b2_4A.mp3)

    static let classNoteSessions: [ClassNoteSession] = [
        // 1. TODAY'S CLASS NOTE (2026-11-30) — Erkundungen B2 Kapitel 4A
        ClassNoteSession(
            id: "classnote-2026-11-30",
            dateISO: "2026-11-30",
            displayDateLabel: "Today · 30 Nov 2026",
            courseTitle: "Erkundungen B2 · Kapitel 4A",
            subtitle: "Hörverstehen (Track 10), Lesetext, Wortschatz & Kurzquiz",
            level: .b2,
            teacherOrSourceTag: "Schubert-Verlag · Erkundungen B2 (4A)",
            listeningSection: ClassNoteListeningSection(
                title: "Hörtext 10: Erkundungen B2 – Kapitel 4A",
                audioFileName: "10_erkundungen_b2_4A.mp3",
                summaryNote: "Bundled MP3 audio from your Download folder (`10_erkundungen_b2_4A.mp3`). Listen at 0.75×–1.25× speed and add or edit your German transcript and English notes below anytime.",
                userTranscriptGerman: "",
                userTranslationEnglish: "",
                comprehensionQuestions: [
                    ListeningQuestion(
                        id: "cn-10-q1",
                        kind: .mainIdea,
                        prompt: "Worüber sprechen die Personen in dieser Aufnahme hauptsächlich? (Main topic check after listening to Track 10)",
                        sentenceWithBlank: nil,
                        options: [
                            "Über Erfahrungen, Meinungen und praktische Herausforderungen im Alltag / Beruf (Kapitel 4A)",
                            "Über eine Flugbuchung am Schalter in Frankfurt",
                            "Über eine dringende Reparatur in einer Autowerkstatt"
                        ],
                        correctAnswer: "Über Erfahrungen, Meinungen und praktische Herausforderungen im Alltag / Beruf (Kapitel 4A)",
                        explanation: "Track 10 introduces the central listening topic of Erkundungen B2."
                    ),
                    ListeningQuestion(
                        id: "cn-10-q2",
                        kind: .fillInBlank,
                        prompt: "Wähle das passende B2-Verb für eine begründete Stellungnahme im Unterricht:",
                        sentenceWithBlank: "Meiner Ansicht nach sollte man beide Argumente sorgfältig ______.",
                        options: ["abwägen", "umbuchen", "verlaufen", "abstellen"],
                        correctAnswer: "abwägen",
                        explanation: "'Argumente gegeneinander abwägen' (to weigh arguments against each other) is a core B2 discussion expression."
                    )
                ]
            ),
            readingPassage: ReadingPassage(
                id: "cn-read-2026-11-30",
                titleGerman: "Kapitel 4A Begleittext: Medien, Kommunikation und gesellschaftlicher Wandel",
                titleEnglish: "Chapter 4A Companion Reading: Media, Communication, and Social Change",
                level: .b2,
                format: .article,
                topic: "Erkundungen B2 · Kapitel 4A",
                estimatedMinutes: 4,
                summaryEnglish: "Class reading note summarizing how digital communication reshapes attention spans, reading habits, and interpersonal dialogue.",
                paragraphs: [
                    ReadingParagraph(
                        id: "cn-p1",
                        speaker: nil,
                        germanText: "Im Unterricht haben wir heute besprochen, wie stark digitale Medien unseren Alltag prägen. Während Informationen heute jederzeit abrufbar sind, fällt es vielen Menschen schwerer, sich über längere Zeit hinweg auf einen anspruchsvollen Text zu konzentrieren.",
                        englishTranslation: "In class today we discussed how strongly digital media shape our everyday lives. While information is now available at any time, many people find it harder to concentrate on a demanding text over an extended period."
                    ),
                    ReadingParagraph(
                        id: "cn-p2",
                        speaker: nil,
                        germanText: "Dennoch bietet die Vernetzung enorme Vorteile: Fachwissen lässt sich schneller austauschen, und internationale Arbeitsgruppen können ohne großen Reiseaufwand zusammenarbeiten. Entscheidend ist ein bewusster Umgang mit der eigenen Aufmerksamkeit.",
                        englishTranslation: "Nevertheless, connectivity offers enormous advantages: specialist knowledge can be exchanged faster, and international working groups can collaborate without major travel effort. What matters most is handling one's own attention mindfully."
                    )
                ],
                glossary: [
                    "prägen": WordGlossaryEntry(
                        normalizedKey: "prägen",
                        surfaceWord: "prägen",
                        lemma: "prägen",
                        partOfSpeech: "Verb",
                        englishMeaning: "to shape, characterize, leave a mark on",
                        article: nil,
                        pluralForm: nil,
                        verbForms: "prägt · prägte · hat geprägt",
                        exampleGerman: "Neue Technologien prägen unsere heutige Arbeitswelt.",
                        exampleEnglish: "New technologies shape our modern working world."
                    ),
                    "abrufbar": WordGlossaryEntry(
                        normalizedKey: "abrufbar",
                        surfaceWord: "abrufbar",
                        lemma: "abrufbar",
                        partOfSpeech: "Adjective",
                        englishMeaning: "accessible, available on demand, retrievable",
                        article: nil,
                        pluralForm: nil,
                        verbForms: nil,
                        exampleGerman: "Alle Unterrichtsmaterialien sind jederzeit online abrufbar.",
                        exampleEnglish: "All class materials are available online at any time."
                    ),
                    "anspruchsvollen": WordGlossaryEntry(
                        normalizedKey: "anspruchsvollen",
                        surfaceWord: "anspruchsvollen",
                        lemma: "anspruchsvoll",
                        partOfSpeech: "Adjective",
                        englishMeaning: "demanding, challenging, sophisticated",
                        article: nil,
                        pluralForm: nil,
                        verbForms: nil,
                        exampleGerman: "Das ist ein sprachlich sehr anspruchsvoller Artikel.",
                        exampleEnglish: "That is a linguistically very demanding article."
                    ),
                    "reiseaufwand": WordGlossaryEntry(
                        normalizedKey: "reiseaufwand",
                        surfaceWord: "Reiseaufwand",
                        lemma: "der Reiseaufwand",
                        partOfSpeech: "Noun",
                        englishMeaning: "travel effort, travel expense/time",
                        article: "der",
                        pluralForm: "no plural",
                        verbForms: nil,
                        exampleGerman: "Durch Videokonferenzen hat sich unser Reiseaufwand halbiert.",
                        exampleEnglish: "Through video conferences our travel effort has been cut in half."
                    ),
                    "aufmerksamkeit": WordGlossaryEntry(
                        normalizedKey: "aufmerksamkeit",
                        surfaceWord: "Aufmerksamkeit",
                        lemma: "die Aufmerksamkeit",
                        partOfSpeech: "Noun",
                        englishMeaning: "attention, mindfulness, attentiveness",
                        article: "die",
                        pluralForm: "die Aufmerksamkeiten",
                        verbForms: nil,
                        exampleGerman: "Ich danke Ihnen herzlich für Ihre Aufmerksamkeit.",
                        exampleEnglish: "I thank you sincerely for your attention."
                    )
                ],
                questions: [
                    ReadingComprehensionQuestion(
                        id: "cn-rq1",
                        prompt: "What challenge of constant digital information availability is mentioned in paragraph 1?",
                        options: [
                            "Many people find it harder to focus on a demanding text for a long period",
                            "Printed books are no longer sold in German bookstores",
                            "Universities banned digital libraries"
                        ],
                        correctIndex: 0,
                        explanation: "Paragraph 1 notes: 'fällt es vielen Menschen schwerer, sich über längere Zeit hinweg auf einen anspruchsvollen Text zu konzentrieren'."
                    ),
                    ReadingComprehensionQuestion(
                        id: "cn-rq2",
                        prompt: "What conclusion does the second paragraph draw?",
                        options: [
                            "Mindful handling of one's own attention ('ein bewusster Umgang mit der eigenen Aufmerksamkeit') is crucial",
                            "International teams should avoid online collaboration",
                            "Travel expenses have doubled due to digital media"
                        ],
                        correctIndex: 0,
                        explanation: "The final sentence emphasizes 'Entscheidend ist ein bewusster Umgang mit der eigenen Aufmerksamkeit'."
                    )
                ],
                sourceStatus: .bundledOffline
            ),
            quizQuestions: [
                QuizQuestion(
                    id: "cn-quiz-1",
                    skill: .grammar,
                    level: .b2,
                    type: .multipleChoice,
                    prompt: "Wähle die richtige B2-Passiversatzform mit 'sich lassen': „Fachwissen kann schneller ausgetauscht werden.“",
                    contextGerman: "Fachwissen ______ schneller austauschen.",
                    options: ["lässt sich", "wird sich", "hat sich", "macht sich"],
                    correctOption: "lässt sich",
                    optionExplanations: [
                        "lässt sich": "Correct! 'etwas lässt sich + Infinitiv' is a high-frequency B2 alternative to the passive with 'können' (can be exchanged).",
                        "wird sich": "Incorrect: 'wird' forms the standard passive with Partizip II ('wird ausgetauscht'), not with an infinitive and 'sich'.",
                        "hat sich": "Incorrect: 'hat sich' requires Partizip II for past tense.",
                        "macht sich": "Incorrect: 'macht sich' does not form a passive replacement."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "In Erkundungen B2, 'sich lassen + Infinitiv' and 'sein + Adjektiv auf -bar' (e.g., abrufbar sein) are key passive alternatives.",
                    grammarRuleTag: "Passiversatzformen (sich lassen / -bar)"
                ),
                QuizQuestion(
                    id: "cn-quiz-2",
                    skill: .vocabulary,
                    level: .b2,
                    type: .matching,
                    prompt: "Ordne den Wortschatz aus der heutigen Stunde (Erkundungen B2 · 4A) den englischen Bedeutungen zu:",
                    contextGerman: nil,
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [
                        MatchingPair(german: "abrufbar", english: "available on demand"),
                        MatchingPair(german: "anspruchsvoll", english: "demanding / challenging"),
                        MatchingPair(german: "prägen", english: "to shape / characterize"),
                        MatchingPair(german: "abwägen", english: "to weigh / balance (arguments)")
                    ],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "Adjectives ending in '-bar' (abrufbar, machbar, lösbar) express that something can be done.",
                    grammarRuleTag: "Kapitel 4A Kernwortschatz"
                ),
                QuizQuestion(
                    id: "cn-quiz-3",
                    skill: .grammar,
                    level: .b2,
                    type: .sentenceOrdering,
                    prompt: "Bilde den Satz aus der heutigen Unterrichtsnotiz:",
                    contextGerman: "English: Specialist knowledge can be exchanged faster today.",
                    options: [],
                    correctOption: "",
                    optionExplanations: [:],
                    matchingPairs: [],
                    scrambledTokens: ["Fachwissen", "lässt", "sich", "heute", "schneller", "austauschen."],
                    correctOrderedSentence: "Fachwissen lässt sich heute schneller austauschen.",
                    generalExplanation: "The conjugated verb 'lässt' stands in position 2, followed by the reflexive pronoun 'sich', and the infinitive 'austauschen' at the end.",
                    grammarRuleTag: "Wortstellung mit 'sich lassen'"
                )
            ],
            vocabularyItems: [
                VocabularyItem(
                    id: "cn-voc-1",
                    germanTerm: "prägen",
                    englishMeaning: "to shape, characterize, leave a mark on",
                    level: .b2,
                    topic: .dailyLife,
                    partOfSpeech: .verb,
                    article: nil,
                    pluralForm: nil,
                    infinitive: "prägen",
                    commonVerbForms: "prägt · prägte · hat geprägt",
                    grammarNote: "Transitive verb (+ Akkusativ); Partizip I/II as adjective: prägend / geprägt von",
                    exampleGerman: "Digitale Medien prägen unseren heutigen Alltag stärker als je zuvor.",
                    exampleEnglish: "Digital media shape our everyday lives today more strongly than ever before.",
                    phoneticHint: "PRAY-gen"
                ),
                VocabularyItem(
                    id: "cn-voc-2",
                    germanTerm: "abwägen",
                    englishMeaning: "to weigh up, balance (pros and cons)",
                    level: .b2,
                    topic: .work,
                    partOfSpeech: .verb,
                    article: nil,
                    pluralForm: nil,
                    infinitive: "abwägen",
                    commonVerbForms: "wägt ab · wog ab · hat abgewogen",
                    grammarNote: "Separable verb: Vor- und Nachteile gegeneinander abwägen",
                    exampleGerman: "Vor einer wichtigen Entscheidung sollte man alle Vor- und Nachteile sorgfältig abwägen.",
                    exampleEnglish: "Before an important decision, one should carefully weigh all pros and cons.",
                    phoneticHint: "AP-vay-gen"
                ),
                VocabularyItem(
                    id: "cn-voc-3",
                    germanTerm: "die Aufmerksamkeit",
                    englishMeaning: "attention, attentiveness",
                    level: .b2,
                    topic: .health,
                    partOfSpeech: .noun,
                    article: "die",
                    pluralForm: "die Aufmerksamkeiten",
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Aufmerksamkeit schenken (+ Dat.) = to pay attention to",
                    exampleGerman: "Entscheidend ist ein bewusster Umgang mit der eigenen Aufmerksamkeit.",
                    exampleEnglish: "What is decisive is handling one's own attention mindfully.",
                    phoneticHint: "OWF-merk-zam-kait"
                ),
                VocabularyItem(
                    id: "cn-voc-4",
                    germanTerm: "anspruchsvoll",
                    englishMeaning: "demanding, challenging, sophisticated",
                    level: .b2,
                    topic: .work,
                    partOfSpeech: .adjective,
                    article: nil,
                    pluralForm: nil,
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Derived from 'der Anspruch' (claim / standard / demand)",
                    exampleGerman: "In Kapitel 4A bearbeiten wir einen sprachlich anspruchsvollen Hörtext.",
                    exampleEnglish: "In Chapter 4A we are working on a linguistically demanding listening text.",
                    phoneticHint: "AN-shprookhs-fol"
                )
            ]
        ),

        // 2. PREVIOUS CLASS NOTE SAMPLE (2026-11-27) — Erkundungen B2 Kapitel 3B
        ClassNoteSession(
            id: "classnote-2026-11-27",
            dateISO: "2026-11-27",
            displayDateLabel: "27 Nov 2026",
            courseTitle: "Erkundungen B2 · Kapitel 3B",
            subtitle: "Bewerbungsgespräch, Konjunktiv II der Vergangenheit & Redemittel",
            level: .b2,
            teacherOrSourceTag: "Unterrichtsnotiz · Kapitel 3B",
            listeningSection: ClassNoteListeningSection(
                title: "Hörnotiz: Rückblick auf ein Vorstellungsgespräch",
                audioFileName: "",
                summaryNote: "Uses on-device German synthesis (or attach an MP3 filename). Focuses on expressing retrospective wishes with 'hätte ... sollen'.",
                userTranscriptGerman: "„Im Nachhinein hätte ich mich noch genauer über die internationalen Standorte der Firma informieren sollen. Trotzdem lief das Gespräch mit der Personalabteilung sehr konstruktiv.“",
                userTranslationEnglish: "'In hindsight, I should have informed myself even more thoroughly about the company's international locations. Nevertheless, the conversation with the HR department went very constructively.'",
                comprehensionQuestions: [
                    ListeningQuestion(
                        id: "cn-27-q1",
                        kind: .mainIdea,
                        prompt: "What does the speaker wish they had done differently before the interview?",
                        sentenceWithBlank: nil,
                        options: [
                            "Researched the company's international locations more thoroughly",
                            "Arrived two hours earlier at reception",
                            "Declined the invitation from HR"
                        ],
                        correctAnswer: "Researched the company's international locations more thoroughly",
                        explanation: "'hätte ich mich noch genauer über die internationalen Standorte ... informieren sollen' expresses retrospective regret/advice."
                    )
                ]
            ),
            readingPassage: ReadingPassage(
                id: "cn-read-2026-11-27",
                titleGerman: "Kapitel 3B Notiz: Erfolgreich verhandeln im Beruf",
                titleEnglish: "Chapter 3B Note: Negotiating Successfully at Work",
                level: .b2,
                format: .article,
                topic: "Work & Career",
                estimatedMinutes: 3,
                summaryEnglish: "Class summary on how to structure arguments politely in professional meetings.",
                paragraphs: [
                    ReadingParagraph(
                        id: "cn27-p1",
                        speaker: nil,
                        germanText: "Wer in einer Verhandlung überzeugen möchte, sollte nicht nur eigene Forderungen stellen, sondern auch den Nutzen für das gesamte Team hervorheben.",
                        englishTranslation: "Anyone who wants to be convincing in a negotiation should not only make their own demands, but also highlight the benefit for the entire team."
                    )
                ],
                glossary: [
                    "hervorheben": WordGlossaryEntry(
                        normalizedKey: "hervorheben",
                        surfaceWord: "hervorheben",
                        lemma: "hervorheben",
                        partOfSpeech: "Verb",
                        englishMeaning: "to emphasize, highlight, stress",
                        article: nil,
                        pluralForm: nil,
                        verbForms: "hebt hervor · hob hervor · hat hervorgehoben",
                        exampleGerman: "Die Projektleiterin hob die gute Zusammenarbeit im Team hervor.",
                        exampleEnglish: "The project manager highlighted the good cooperation within the team."
                    )
                ],
                questions: [
                    ReadingComprehensionQuestion(
                        id: "cn27-rq1",
                        prompt: "What makes a workplace negotiation more convincing according to the note?",
                        options: [
                            "Highlighting the benefit for the entire team ('den Nutzen für das gesamte Team hervorheben')",
                            "Refusing every compromise",
                            "Speaking only in short commands"
                        ],
                        correctIndex: 0,
                        explanation: "The note advises highlighting the benefit for the whole team in addition to one's own requests."
                    )
                ],
                sourceStatus: .bundledOffline
            ),
            quizQuestions: [
                QuizQuestion(
                    id: "cn27-quiz-1",
                    skill: .grammar,
                    level: .b2,
                    type: .fillInBlank,
                    prompt: "Ergänze den Konjunktiv II der Vergangenheit mit Modalverb:",
                    contextGerman: "Im Nachhinein ______ ich mich genauer über die Firma informieren sollen.",
                    options: ["hätte", "würde", "wäre", "hatte"],
                    correctOption: "hätte",
                    optionExplanations: [
                        "hätte": "Correct! Retrospective modal constructions in Konjunktiv II use 'hätte + Infinitiv + Modalverb im Infinitiv' ('hätte ... informieren sollen').",
                        "würde": "Incorrect: 'würde' is not used with the double-infinitive past modal construction.",
                        "wäre": "Incorrect: 'sollen' and 'informieren' form their perfect tense with 'haben' ('hätte'), not 'sein'.",
                        "hatte": "Incorrect: 'hatte' is indicative past (Plusquamperfekt), whereas unreal retrospective regret requires 'hätte'."
                    ],
                    matchingPairs: [],
                    scrambledTokens: [],
                    correctOrderedSentence: "",
                    generalExplanation: "To say 'I should have done X' in German, use: Ich hätte X machen sollen.",
                    grammarRuleTag: "Konjunktiv II der Vergangenheit mit Modalverben"
                )
            ],
            vocabularyItems: [
                VocabularyItem(
                    id: "cn27-voc-1",
                    germanTerm: "hervorheben",
                    englishMeaning: "to highlight, emphasize",
                    level: .b2,
                    topic: .work,
                    partOfSpeech: .verb,
                    article: nil,
                    pluralForm: nil,
                    infinitive: "hervorheben",
                    commonVerbForms: "hebt hervor · hob hervor · hat hervorgehoben",
                    grammarNote: "Separable strong verb (+ Akkusativ)",
                    exampleGerman: "Im Vorstellungsgespräch solltest du deine praktischen Erfahrungen hervorheben.",
                    exampleEnglish: "In the job interview you should highlight your practical experience.",
                    phoneticHint: "her-FOR-hay-ben"
                ),
                VocabularyItem(
                    id: "cn27-voc-2",
                    germanTerm: "im Nachhinein",
                    englishMeaning: "in hindsight, retrospectively, afterwards",
                    level: .b2,
                    topic: .dailyLife,
                    partOfSpeech: .phrase,
                    article: nil,
                    pluralForm: nil,
                    infinitive: nil,
                    commonVerbForms: nil,
                    grammarNote: "Often paired with Konjunktiv II der Vergangenheit",
                    exampleGerman: "Im Nachhinein erwies sich die Entscheidung als völlig richtig.",
                    exampleEnglish: "In hindsight, the decision turned out to be completely right.",
                    phoneticHint: "im NAKH-hi-nain"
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
