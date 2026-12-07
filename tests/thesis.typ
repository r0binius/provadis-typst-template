// Gesamtdokument mit allen Teilen; Fehlschlag = Kompilierfehler.
// Aufruf über ../check.sh, Sprache per --input lang=de|en
#import "../lib.typ": *

#show: thesis.with(
  title: [Titel], type: [Bachelorarbeit], date: "01.01.2027",
  student: (name: "Max Mustermann", matrikel: "X123", group: "BIN-T25-F3", email: "max@example.org"),
  supervisors: (reviewer: "Prof. Dr. A", co-reviewer: "M.Sc. B"),
  lang: sys.inputs.at("lang", default: "de"),
  confidential: "Firma GmbH",
  glossary: ("Backend": [Serverseitiger Teil.]),
  abbreviations: ((key: "api", short: "API", long: "Application Programming Interface", plural: "APIs"),),
  symbols: [$n$ Anzahl],
  bibliography: bibliography("references.bib"),
  ai-directory: (([ChatGPT 1], [Prompt], [Verwendung]),),
  ai-note: [Hinweis.],
  legal-sources: [BDSG],
  appendix: [= Anhang A <anh:a>],
)

= Kapitel

Quelle @fielding_architectural_2000[S. 14], @api, #glspl("api"), #gls("api", first: true).

#figure(ptable(columns: (1cm, 1fr), header: ([ID], [Text]), [F1], [x]), caption: [Tabelle.]) <tab:t>
#figure(ptable(style: "booktabs", columns: 2, header: ([A], [B]), [1], [2]), caption: [Booktabs.])
#figure(flow[A][B], caption: [Abbildung.]) <fig:f>
#figure(flow[A][`GET /`], kind: image, caption: [Mit Code.])
#figure(```python
pass
```, caption: [Code.]) <lst:l>

@tab:t, @fig:f, @lst:l, @anh:a.
