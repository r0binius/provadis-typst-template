#import "@local/provadis:0.1.0": *

#show: thesis.with(
  // --- Deckblatt ---------------------------------------------------------------
  title: [Titel der Arbeit],
  type: [Bachelorarbeit], // Masterarbeit / Wissenschaftlich angeleitete Berufspraxis / Wissenschaftlicher Kurzbericht
  course: none, // Fach – nur bei Praxisberichten
  degree: "Bachelor of Science (B.Sc.)",
  program: "Informatik (Telekom)",
  date: "TT.MM.JJJJ",
  student: (
    name: "Max Mustermann",
    matrikel: "X123",
    group: "BIN-T25-F3",
    email: "max.mustermann@stud-provadis-hochschule.de",
    // phone: "+49 123 456789",
  ),
  supervisors: (
    reviewer: "Prof. Dr. Vorname Nachname",
    co-reviewer: "M.Sc. Vorname Nachname", // nur Bachelor-/Masterarbeit
  ),
  lang: "de",

  // --- Vorspann ----------------------------------------------------------------
  // confidential: "Firma GmbH", // Sperrvermerk – nur wenn zwingend nötig
  glossary: (
    "Backend": [Serverseitiger Teil einer Anwendung.],
  ),
  // Im Text: @ki -> beim ersten Mal „Künstliche Intelligenz (KI)“, danach „KI“
  abbreviations: (
    (key: "ki", short: "KI", long: "Künstliche Intelligenz"),
    (key: "api", short: "API", long: "Application Programming Interface", plural: "APIs"),
  ),

  // --- Nachspann ---------------------------------------------------------------
  bibliography: bibliography("references.bib"),
  appendix: include "chapters/anhang.typ", // none -> kein Anhang
  ai-directory: none, // none -> „Es wurde keine KI verwendet.“
  // ai-directory: (([ChatGPT 1], [Ausgangsprompt], [weiterentwickelt]),),
  declaration: (place: "Frankfurt (Main)"),
)

#include "chapters/01-einleitung.typ"
