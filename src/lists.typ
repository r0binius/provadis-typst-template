// Verzeichnisse, die aus Daten erzeugt werden. Jede Funktion nimmt
// alternativ fertigen Inhalt (content) entgegen und gibt ihn unverändert aus.

#import "helpers.typ": ptable, header-grey

// Sortierschlüssel nach deutscher Wörterbuchordnung: ohne Groß-/Kleinschreibung, Ä wie A
#let sort-key(s) = lower(s).replace("ä", "a").replace("ö", "o").replace("ü", "u").replace("ß", "ss")

// Einträge eines Dictionaries alphabetisch sortieren
#let _sorted(dict) = dict.pairs().sorted(key: ((term, _)) => sort-key(term))

/// Glossar: ("Begriff": [Erklärung], ...) -> zweispaltige Tabelle
#let glossary(entries, columns) = {
  assert(type(entries) in (dictionary, content), message: "glossary: (\"Begriff\": [Erklärung], …) oder content erwartet")
  if type(entries) == content { return entries }
  ptable(
    columns: (30%, 70%),
    header: columns,
    fill: header-grey,
    .._sorted(entries).map(((term, text)) => ([#term], text)).flatten(),
  )
}

/// Abkürzungsverzeichnis über glossarium: Kürzel | Langform ........ Seiten
#let abbreviations(entries, print-glossary) = {
  assert(type(entries) in (array, content), message: "abbreviations: ((key: \"api\", short: \"API\", long: \"…\"), …) oder content erwartet")
  if type(entries) == content { return entries }
  set par(justify: false)
  print-glossary(
    entries,
    show-all: true,
    deduplicate-back-references: true,
    // nach Kürzel statt nach Schlüssel; Kürzel als content -> Schlüssel
    entry-sortkey: e => sort-key(if type(e.short) == str { e.short } else { e.key }),
    // shortcut: Kürzelspalte fest 2 cm, bei längeren Kürzeln verbreitern
    user-print-title: e => [#box(width: 2cm, e.short)#e.long #box(width: 1fr, repeat(gap: 0.45em)[.])],
  )
}

/// KI-Verzeichnis (Anforderungen 3.4): Zeilen ([System Nr.], [Prompt], [Verwendung])
/// in der Reihenfolge der Verwendung im Text. Leer -> „Es wurde keine KI verwendet.“
#let ai-directory(rows, note, columns, no-ai) = {
  if rows == none or rows == () { return no-ai }
  if type(rows) != array { return { rows; parbreak(); note } }
  assert(rows.all(r => type(r) == array and r.len() == 3), message: "ai-directory: jede Zeile braucht 3 Zellen ([System Nr.], [Prompt], [Verwendung])")
  ptable(
    columns: (4.35cm, 1fr, 2.9cm),
    header: columns,
    ..rows.flatten(),
  )
  note
}
