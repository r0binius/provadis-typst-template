// Deckblatt (Anforderungen 3.2, Punkt 1)

#import "layout.typ": leading

/// s: Sprachtexte, m: Metadaten (title, type, course, degree, program,
/// date, logo, student, supervisors)
#let title-page(s, m) = page(
  margin: (left: 2cm, right: 2cm, top: 2cm, bottom: 1cm),
  header: none,
  footer: none,
  numbering: none,
)[
  #set par(justify: false, leading: leading, spacing: leading)
  // Titel, Grad und Fachbereich 1,5-zeilig (21,6 pt Zeilenabstand) wie in LaTeX
  #let wide(body) = { set par(leading: 13.66pt); body }
  #move(dx: -5mm, block(width: 35%, m.logo))
  // Abstände: LaTeX-Werte (15/10/30/15 mm) + gemessene Korrektur, damit
  // das Deckblatt deckungsgleich mit der LaTeX-Vorlage ist
  #v(15mm + 2.9pt)
  #align(center)[
    #m.type
    #v(10mm - 1.7pt)
    #wide(text(size: 12pt, weight: "bold", m.title))
    #v(30mm + 3.8pt)
    #wide[
      #if m.course != none [#(s.course)(m.course)] else [#(s.degree)(m.degree)] \
      #(s.program)(m.program)
    ]
    #v(15mm + 1.1pt)
    #wide(s.faculty)
    #v(15mm)
    #m.student.name \
    #s.matrikel #m.student.matrikel \
    #m.student.group \
    #m.student.email
    #if m.student.phone != none [\ #m.student.phone]
  ]
  #v(1fr)
  #grid(
    columns: 2,
    column-gutter: 12pt,
    row-gutter: 15.6pt,
    s.reviewer, m.supervisors.reviewer,
    ..if m.supervisors.co-reviewer != none { (s.co-reviewer, m.supervisors.co-reviewer) },
    s.date, m.date,
  )
  #v(16.2pt)
]
