// Hauptfunktion: Satzregeln und Aufbau des Gesamtdokuments.
//
// Typst-Portierung von provadis-thesis.cls (Marlon Spangenberg, Linus Jahn,
// überarbeitet von Robin Adamietz), ergänzt um die „Formalen Anforderungen an
// WAB/Kurzberichte, Bachelorarbeiten und Masterarbeiten“ (SoSe 2023).

#import "strings.typ": strings, declaration-text
#import "layout.typ": header, leading, tight, gap, spacing, indent, size, phase, section
#import "title-page.typ": title-page
#import "lists.typ"
// Einzige Stelle mit der glossarium-Version; lib.typ exportiert gls/glspl von hier
#import "@preview/glossarium:0.5.10": make-glossary, register-glossary, print-glossary, gls, glspl

/// Gesamtdokument. Die Reihenfolge der Verzeichnisse folgt den Anforderungen
/// (Abschnitt 3.2, Punkt 2): Sperrvermerk, Inhalts-, Abbildungsverzeichnis,
/// Glossar, Tabellen-, Abkürzungs-, Symbolverzeichnis | Text |
/// Literatur-, KI-, Rechtsquellen-, Anhangsverzeichnis, Ehrenwörtliche Erklärung.
#let thesis(
  // Deckblatt
  title: [Thesis Title],
  type: [Wissenschaftlich angeleitete Berufspraxis (WAB)],
  course: none, // Fach / Veranstaltung (bei Praxisberichten); none -> Abschlussarbeit
  degree: "Bachelor of Science (B.Sc.)",
  program: "Informatik (Telekom)",
  date: none, // Abgabedatum (Pflicht)
  student: (:), // (name, matrikel, group, email, phone) – alle außer phone Pflicht
  supervisors: (:), // (reviewer, co-reviewer) – co-reviewer bei Bachelor-/Masterarbeiten
  logo: auto,
  lang: "en",
  // Vorspann (jeweils none = entfällt)
  confidential: none, // Firmenname -> Sperrvermerk
  show-figures: auto, // auto = nur wenn Abbildungen vorhanden
  show-tables: auto, // auto = nur wenn Tabellen vorhanden
  show-listings: auto, // auto = nur wenn Codeausschnitte vorhanden
  glossary: none, // ("Begriff": [Erklärung], ...) oder content
  abbreviations: none, // ((key: "ki", short: "KI", long: "Künstliche Intelligenz"), ...) oder content
  symbols: none,
  // Nachspann
  bibliography: none, // bibliography("references.bib")
  citation-style: "ieee",
  ai-directory: none, // (([System Nr.], [Prompt], [Verwendung]), ...); none -> „keine KI“
  ai-note: none, // Text unter der Tabelle
  legal-sources: none,
  appendix: none, // Kapitel mit = Überschrift, nummeriert A, B, …
  declaration: (:), // (place, date, signature); date: auto = Abgabedatum
  body,
) = {
  let s = strings.at(lang)
  let student = (name: none, matrikel: none, group: none, email: none, phone: none) + student
  let supervisors = (reviewer: none, co-reviewer: none) + supervisors
  // Fehlende Pflichtangaben melden statt Platzhalter aufs Deckblatt zu setzen
  let missing = (
    ("name", "matrikel", "group", "email").filter(k => student.at(k) == none).map(k => "student." + k)
      + if supervisors.reviewer == none { ("supervisors.reviewer",) } else { () }
      + if date == none { ("date",) } else { () }
  )
  assert(missing == (), message: "thesis: fehlende Angaben: " + missing.join(", "))
  let declaration = (place: "Frankfurt (Main)", date: auto, signature: none) + declaration
  if declaration.date == auto { declaration.date = date }
  let logo = if logo == auto { image("../assets/provadis-logo.png") } else { logo }

  set document(title: title, author: student.name)

  // --- Seite: Ränder gemäß Anforderungen (links/oben 3 cm, rechts/unten 2 cm)
  set page(
    paper: "a4",
    margin: (left: 3cm, right: 2cm, top: 3cm, bottom: 2cm),
    header: header,
    header-ascent: spacing,
    footer: none, // Seitenzahl steht wie in der LaTeX-Vorlage in der Kopfzeile
  )

  // --- Typografie: Times New Roman 12 pt, Blocksatz, Silbentrennung, 1,5-zeilig
  set text(font: ("Times New Roman", "Times"), size: size.body, lang: lang, hyphenate: true)
  set par(justify: true, leading: leading, spacing: spacing, first-line-indent: 0pt)
  set block(spacing: spacing)
  show raw: set text(size: 1.15em) // Monospace-Schrift optisch so groß wie Times 12 pt
  show raw.where(block: true): set text(size: size.small)
  show footnote.entry: set text(size: size.small)
  show link: it => if std.type(it.dest) == str { text(fill: blue, it) } else { it }
  set quote(block: true)
  show quote.where(block: true): set pad(x: indent)
  // Begriffsliste (/ Begriff: Text): hängend eingerückt wie Blockzitate
  set terms(hanging-indent: indent, separator: h(0.5em))
  set list(indent: gap)
  set enum(indent: gap)

  // --- Überschriften (14 pt Kapitel, 12 pt darunter), einzeilig gesetzt.
  // Kapitel mit doppeltem Absatzabstand davor, alle mit Grundabstand danach.
  // Nummernbreiten wie provadis-thesis.cls (aus der Word-Vorlage)
  show heading: set text(size: size.body, weight: "bold")
  show heading: set block(above: spacing, below: gap)
  show heading: set par(justify: false, leading: tight)
  show heading: it => {
    let number = if it.numbering != none {
      let n = counter(heading).display(it.numbering)
      let width = (0.762cm, 1.016cm, 1.270cm).at(it.level - 1, default: none)
      if width == none { n + h(1em) } else { box(width: width, n) }
    }
    block(number + it.body)
  }
  show heading.where(level: 1): set text(size: size.chapter)
  show heading.where(level: 1): set block(above: 2 * spacing)
  show heading.where(level: 1): it => {
    for kind in (image, table, raw) { counter(figure.where(kind: kind)).update(0) }
    it
  }
  show heading.where(level: 4): set text(weight: "regular", style: "italic")

  // --- Abbildungen und Tabellen: „Figure 4.1 Beschriftung“ zwischen Linien
  set figure(numbering: n => numbering("1.1", counter(heading).get().first(), n))
  set figure.caption(position: bottom)
  set figure(gap: gap / 2)
  show figure.where(kind: image): set figure(supplement: s.figure)
  show figure.where(kind: table): set figure(supplement: s.table)
  show figure.where(kind: raw): set figure(supplement: s.listing)
  show figure.where(kind: raw): set align(left)
  show figure: set block(breakable: true)
  // Beschriftung in Textgröße einzeilig, Linien mit halbem Grundabstand
  show figure.caption: it => block(width: 100%, {
    set align(left)
    set text(size: size.body) // auch wenn der Inhalt (z. B. Algorithmus) kleiner gesetzt ist
    set par(justify: false, leading: tight, spacing: gap / 2)
    set block(spacing: gap / 2)
    line(length: 100%, stroke: 0.4pt)
    [#it.supplement #context it.counter.display(it.numbering) #emph(it.body)]
    line(length: 100%, stroke: 0.4pt)
  })

  // --- Abkürzungen: @key im Text. Muss nach den figure-Regeln stehen, sonst
  // überschreiben sie glossariums Einträge (die intern Figures sind).
  show: make-glossary
  if std.type(abbreviations) == array { register-glossary(abbreviations) }

  // --- Verzeichnisse
  // Einträge wie tocloft in der LaTeX-Vorlage: Einzug 0 / 1,5 / 3,8 em,
  // Nummernbreite 1,5 / 2,3 / 3,2 em, Abbildungen/Tabellen mit 2,9 cm breiter
  // Nummernspalte, Seitenzahl rechtsbündig in 1,55 em. Einträge mit
  // Grundabstand, Kapitel fett mit Absatzabstand davor
  show outline.entry: it => context {
    let is-heading = it.element.func() == heading
    let level = it.level
    let indent = if is-heading { (0em, 1.5em, 3.8em).at(level - 1, default: 3.8em + (level - 3) * 3.2em) } else { 0em }
    let prefix = it.prefix()
    let number-width = if prefix == none { 0pt } else if is-heading {
      (1.5em, 2.3em, 3.2em).at(level - 1, default: 4.1em)
    } else { calc.max(2.9cm.to-absolute(), measure(prefix).width + 1em.to-absolute()) }
    let entry = grid(
      columns: (number-width, 1fr),
      prefix,
      [#it.body() #box(width: 1fr, repeat(gap: 0.45em)[.])#h(0.45em)#box(width: 1.55em, align(right, it.page()))],
    )
    set text(weight: if is-heading and level == 1 { "bold" } else { "regular" })
    set par(justify: false)
    block(above: if is-heading and level == 1 { spacing } else { gap }, below: gap, pad(left: indent, link(it.element.location(), entry)))
  }

  let has(kind, setting) = setting == true or (setting == auto and query(figure.where(kind: kind)).len() > 0)

  // === Titelseite (ohne Seitenzahl) =========================================
  title-page(s, (
    logo: logo,
    title: title,
    type: type,
    course: course,
    degree: degree,
    program: program,
    date: date,
    student: student,
    supervisors: supervisors,
  ))

  // === Vorspann: römische Seitenzahlen i, ii, iii ===========================
  phase("i", none, {
    if confidential != none { section(s.confidentiality, (s.confidential-text)(confidential)) }
    section(s.contents, outline(title: none, depth: 3), outlined: false)
    context if has(image, show-figures) {
      section(s.figures, outline(title: none, target: figure.where(kind: image)))
    }
    if glossary != none { section(s.glossary, lists.glossary(glossary, s.glossary-columns)) }
    context if has(table, show-tables) {
      section(s.tables, outline(title: none, target: figure.where(kind: table)))
    }
    context if has(raw, show-listings) {
      section(s.listings, outline(title: none, target: figure.where(kind: raw)))
    }
    if abbreviations != none { section(s.abbreviations, lists.abbreviations(abbreviations, print-glossary)) }
    if symbols != none { section(s.symbols, symbols) }
  })

  // === Hauptteil: arabische Seitenzahlen 1, 2, 3 ============================
  phase("1", "1.1", body)

  // === Nachspann: römische Großbuchstaben I, II, III ========================
  phase("I", none, {
    if bibliography != none {
      set std.bibliography(title: none, style: citation-style)
      section(s.bibliography, bibliography)
    }
    section(s.ai-directory, lists.ai-directory(ai-directory, ai-note, s.ai-columns, s.no-ai))
    if legal-sources != none { section(s.legal-sources, legal-sources) }
    if appendix != none {
      section(s.appendix, {
        counter(heading).update(0)
        set heading(numbering: "A.1", supplement: s.appendix)
        set figure(numbering: n => numbering("A.1", counter(heading).get().first(), n))
        appendix
      })
    }
    section(s.declaration, {
      text(lang: "de", declaration-text)
      v(spacing)
      [#declaration.place, #declaration.date]
      // Platz für die Unterschrift über der Linie
      block(height: 2 * spacing, width: 100%, align(bottom, declaration.signature))
      stack(spacing: gap / 2, line(length: 7cm, stroke: 0.4pt), student.name)
    })
  })
}
