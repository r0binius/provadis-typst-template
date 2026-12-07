// Seitenaufbau: Kopfzeile, Seitenzählung, Abschnitte von Vor- und Nachspann.

// Grundwerte. Alle Schriftgrößen und Abstände der Vorlage leiten sich hiervon ab.

/// Schriftgrößen (Anforderungen 3.2, Punkt 4: Times New Roman 12 / Kapitel 14 / Fußnoten 10).
/// small gilt auch für Tabellen, Diagramme und Codeblöcke.
#let size = (body: 12pt, chapter: 14pt, small: 10pt)

/// Zeilenabstand für 1,5-zeiligen Satz (Grundlinienabstand ≈ 1,725 em wie
/// Word „1,5 Zeilen“ bei 12 pt Times)
#let leading = 1.06em

/// Einzeiliger Satz: Überschriften, Tabellenzellen, Beschriftungen
#let tight = 0.65em

/// Grundabstand (eine Zeilenhöhe ohne Durchschuss): unter Überschriften,
/// Innenabstand von Tabellenzellen (halb), Spaltenabstände
#let gap = size.body

/// Abstand zwischen Absätzen und Blöcken (Listen, Zitate, Tabellen, Abbildungen)
#let spacing = leading.em * size.body + gap

/// Einzug von Blockzitaten und Begriffslisten
#let indent = 2 * size.body

/// Linienstärke für Tabellen, Diagramme, Beschriftungen, Kopfzeile
#let rule = 0.4pt

/// Kopfzeile: aktueller Kapitelname links, Seitenzahl rechts, Linie darunter
#let header = context {
  let page-no = here().page()
  let chapters = query(heading.where(level: 1)).filter(h => h.location().page() <= page-no)
  if chapters.len() == 0 { return }
  set text(style: "italic")
  block(
    width: 100%,
    stroke: (bottom: rule),
    inset: (bottom: gap / 2),
    grid(
      columns: (1fr, auto),
      chapters.last().body,
      if query(<provadis-restart>).any(m => m.location().page() == page-no) {
        numbering(page.numbering, 1)
      } else {
        counter(page).display()
      },
    ),
  )
}

/// Dokumentteil (Vorspann / Hauptteil / Nachspann) mit eigener Seitenzählung
#let phase(page-numbering, heading-numbering, body) = {
  set page(numbering: page-numbering)
  // Seitenzählung neu beginnen. Die Kopfzeile wird vor dem Seiteninhalt
  // ausgewertet und sieht das Counter-Update daher noch nicht – die Markierung
  // sagt ihr, dass auf dieser Seite eine neue Zählung (1 / i / I) beginnt.
  counter(page).update(1)
  [#metadata(none) <provadis-restart>]
  set heading(numbering: heading-numbering)
  body
}

/// Unnummeriertes Kapitel auf neuer Seite, das im Inhaltsverzeichnis steht
/// (Ersatz für \chapter* + \addcontentsline)
#let section(title, body, outlined: true) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: outlined, title)
  body
}
