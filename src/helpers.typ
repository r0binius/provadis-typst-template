// Hilfsfunktionen für den Inhalt der Kapitel.

#import "layout.typ"

/// Linienstärke für Tabellen und Diagramme
#let rule = 0.4pt

#let header-blue = rgb("#D9EAF7")

#let header-grey = rgb("#C0C0C0")

/// Tabelle im Provadis-Stil. Kopfzeile wird bei Seitenumbrüchen wiederholt,
/// unten steht „Fortsetzung auf der nächsten Seite“ auf jeder Seite außer der
/// letzten (Ersatz für xltabular).
///   columns: Spaltenbreiten, z. B. (1cm, 3.5cm, 1fr)
///   header:  Array mit Spaltenüberschriften
///   style:   "grid"     – Gitterlinien, farbige fette Kopfzeile (Verzeichnisse)
///            "booktabs" – nur Linien oben, unter der Kopfzeile und unten, ohne
///                         Außenabstand, einzeilig (wie die Tabellen im Text der
///                         LaTeX-WAB). Gruppen trennen: table.hline() zwischen Zellen
///   size:    Schriftgröße; Standard 10 pt wie Fußnoten
///   fill:    Farbe der Kopfzeile (nur grid)
/// Zellen einzeilig mit halbem Grundabstand als Innenabstand
#let ptable(columns: (auto, 1fr), header: (), style: "grid", size: layout.size.small, fill: header-blue, ..cells) = {
  assert(style in ("grid", "booktabs"), message: "ptable: style muss \"grid\" oder \"booktabs\" sein")
  let grid-style = style == "grid"
  let id = counter("provadis-ptable")
  id.step()
  set text(size: size)
  set par(justify: false, leading: layout.tight, spacing: layout.tight)
  set block(spacing: layout.tight) // sonst Absatzabstand des Textes um Listen in Zellen
  let inset = layout.gap / 2
  let ncols = if type(columns) == array { columns.len() } else if type(columns) == int { columns } else { 1 }
  let continued = context {
    let end = query(metadata.where(value: ("provadis-ptable-end", id.get()))).first()
    if end.location().page() > here().page() {
      pad(inset, align(right, emph(if text.lang == "de" [Fortsetzung auf der nächsten Seite] else [Continued on the next page])))
    }
  }
  if grid-style {
    table(
      columns: columns,
      stroke: rule,
      inset: inset,
      align: left + top,
      table.header(..header.map(h => table.cell(fill: fill, strong(h)))),
      ..cells,
      // Höhe 0 auf der letzten Seite: Linie fällt mit der unteren Tabellenlinie zusammen
      table.footer(table.cell(colspan: ncols, inset: 0pt, stroke: (x: rule, bottom: rule), continued)),
    )
  } else {
    table(
      columns: columns,
      stroke: none,
      // außen kein Abstand (LaTeX @{...}@{})
      inset: (x, y) => (
        left: if x == 0 { 0pt } else { inset },
        right: if x == ncols - 1 { 0pt } else { inset },
        y: inset,
      ),
      align: left + top,
      table.header(table.hline(stroke: rule), ..header, table.hline(stroke: rule)),
      ..cells,
      table.hline(stroke: rule),
      table.footer(table.cell(colspan: ncols, inset: 0pt, stroke: (bottom: rule), continued)),
    )
  }
  context [#metadata(("provadis-ptable-end", id.get()))]
}

/// Einfaches Flussdiagramm aus Kästen mit Pfeilen (Ersatz für die
/// TikZ-Diagramme der LaTeX-Vorlage): flow[A][B][C]
#let flow(gap: 0.9cm, ..items) = {
  let arrow = box(width: gap, {
    set align(horizon)
    stack(
      dir: ltr,
      line(length: gap - 4pt, stroke: rule),
      polygon(fill: black, (0pt, -2.2pt), (4pt, 0pt), (0pt, 2.2pt)),
    )
  })
  let boxes = items.pos().map(it => rect(radius: 3pt, inset: layout.gap / 2, stroke: rule, text(size: layout.size.small, it)))
  align(center, grid(
    columns: boxes.len() * 2 - 1,
    align: horizon,
    ..boxes.intersperse(arrow),
  ))
}
