// Sprachabhängige Texte (en/de) und Wortlaut der Ehrenwörtlichen Erklärung.

#let strings = (
  en: (
    contents: "Contents",
    figures: "List of Figures",
    tables: "List of Tables",
    glossary: "Glossary",
    abbreviations: "Abbreviations",
    symbols: "List of Symbols",
    bibliography: "Bibliography",
    ai-directory: "AI-Directory",
    no-ai: "No AI was used.",
    legal-sources: "List of Legal Sources",
    appendix: "Appendix",
    declaration: "Ehrenwörtliche Erklärung", // Wortlaut ist deutsch vorgeschrieben
    confidentiality: "Confidentiality Notice",
    figure: "Figure",
    table: "Table",
    listing: "Listing",
    listings: "List of Listings",
    course: c => [Submitted as part of the course: #c],
    degree: d => [Submitted in partial fulfillment of the requirements for the academic degree of \ '#d'],
    program: p => [in the degree program '#p'],
    faculty: [submitted to the faculty 'Informatik und Wirtschaftsinformatik' of \ Provadis School of International Management and Technology \ from],
    matrikel: "Matrikel-Nr.:",
    reviewer: "Reviewer:",
    co-reviewer: "Second Reviewer:",
    glossary-columns: ([Term], [Definition / Explanation]),
    ai-columns: ([System / Use No.], [Prompt], [Use]),
    date: "End of processing period:",
    confidential-text: c => [
      This thesis was prepared using confidential information of the company "#c". This thesis may not be made accessible to third parties without the express consent of the company "#c".

      All use for the purpose of review by the university and by service providers commissioned by the university is explicitly permitted. Such review also includes plagiarism checks and the examination of the use of artificial intelligence by means of corresponding IT platforms.
    ],
  ),
  de: (
    contents: "Inhaltsverzeichnis",
    figures: "Abbildungsverzeichnis",
    tables: "Tabellenverzeichnis",
    glossary: "Glossar",
    abbreviations: "Abkürzungsverzeichnis",
    symbols: "Symbolverzeichnis",
    bibliography: "Literaturverzeichnis",
    ai-directory: "KI-Verzeichnis",
    no-ai: "Es wurde keine KI verwendet.",
    legal-sources: "Rechtsquellenverzeichnis",
    appendix: "Anhang",
    declaration: "Ehrenwörtliche Erklärung",
    confidentiality: "Sperrvermerk",
    figure: "Abbildung",
    table: "Tabelle",
    listing: "Codeausschnitt",
    listings: "Codeverzeichnis",
    course: c => [Vorgelegt im Rahmen der Veranstaltung: #c],
    degree: d => [Vorgelegt zur Erlangung des akademischen Grades \ „#d“],
    program: p => [im Studiengang „#p“],
    faculty: [eingereicht beim Fachbereich „Informatik und Wirtschaftsinformatik“ der \ Provadis School of International Management and Technology \ von],
    matrikel: "Matrikel-Nr.:",
    reviewer: "Referent:in:",
    co-reviewer: "Korreferent:in:",
    glossary-columns: ([Begriff], [Definition / Erläuterung]),
    ai-columns: ([System / Nr.], [Prompt], [Verwendung]),
    date: "Abgabedatum:",
    confidential-text: c => [
      Diese Arbeit wurde unter Verwendung von vertraulichen Informationen der Firma „#c“ angefertigt. Diese Arbeit darf Dritten ohne ausdrückliche Zustimmung der Firma „#c“ nicht zugänglich gemacht werden.

      Jegliche Nutzung zum Zwecke der Begutachtung durch die Hochschule und durch von der Hochschule beauftragte Dienstleister ist ausdrücklich gestattet. Dies umfasst auch die Plagiatsprüfung sowie die Prüfung des Einsatzes künstlicher Intelligenz mittels entsprechender IT-Plattformen.
    ],
  ),
)

// Ehrenwörtliche Erklärung – Wortlaut gemäß Anforderungen, Abschnitt 3.5
#let declaration-text = [Hiermit bestätige ich, dass ich die vorliegende Arbeit persönlich und selbständig verfasst und keine anderen als die angegebenen Quellen und Hilfsmittel verwendet habe. Alle Stellen, die wörtlich oder sinngemäß anderen Quellen entnommen wurden, sind als solche kenntlich gemacht. Die Zeichnungen, Abbildungen und Tabellen in dieser Arbeit sind von mir selbst erstellt oder wurden mit einem entsprechenden Quellennachweis versehen. Diese Arbeit wurde weder in gleicher noch in ähnlicher Form von mir an anderen Hochschulen zur Erlangung eines akademischen Abschlusses eingereicht.]
