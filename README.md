# provadis

Typst-Paket für wissenschaftliche Arbeiten an der Provadis Hochschule (WAB, wissenschaftlicher Kurzbericht, Bachelor- und Masterarbeit) nach den *Formalen Anforderungen an WAB/Kurzberichte, Bachelorarbeiten und Masterarbeiten* (SoSe 2023).

Für eine neue Arbeit [provadis-typst-example](https://github.com/r0binius/provadis-typst-example) verwenden: Es enthält das Paket bereits unter `provadis/`. Dieses Repository dient der Entwicklung des Pakets; `./check.sh` kompiliert alle Tests.

```text
lib.typ               exportiert thesis, ptable, flow, gls, glspl
src/thesis.typ        Satzregeln, Reihenfolge der Dokumentteile
src/layout.typ        Grundwerte für Größen und Abstände, Kopfzeile, Seitenzählung
src/title-page.typ    Deckblatt
src/lists.typ         Glossar, Abkürzungs- und KI-Verzeichnis
src/helpers.typ       ptable, flow
src/strings.typ       Texte de/en, Ehrenwörtliche Erklärung
tests/                Sortierung, mehrseitige Tabelle, Gesamtdokument de/en
```

## Parameter von `thesis`

| Parameter | Bedeutung |
|---|---|
| `title`, `type` | Titel und Art der Arbeit, z. B. `[Bachelorarbeit]` |
| `course` | Fach/Veranstaltung (Praxisberichte). `none` → Text zur Erlangung des Grades mit `degree` |
| `degree`, `program`, `date` | Akademischer Grad, Studiengang, Abgabedatum |
| `student` | `(name:, matrikel:, group:, email:, phone:)`. Alle Pflicht außer `phone`; fehlt eine Angabe (auch `date`, `supervisors.reviewer`), bricht die Kompilierung mit einer Meldung ab |
| `supervisors` | `(reviewer:, co-reviewer:)`. `co-reviewer` (Korreferent:in) nur bei Bachelor-/Masterarbeit |
| `lang` | `"en"` oder `"de"` (Überschriften, Beschriftungen, Deckblatt) |
| `confidential` | Firmenname → Sperrvermerk. Nur wenn zwingend nötig |
| `glossary` | `("Begriff": [Erklärung], …)`. Wird alphabetisch sortiert |
| `abbreviations` | `((key: "api", short: "API", long: "Application Programming Interface", plural: "APIs"), …)`. Wird alphabetisch sortiert, mit Seitenzahlen. Im Text `@api` (siehe unten) |
| `symbols`, `legal-sources` | Optionale Verzeichnisse (content, `none` = entfällt) |
| `appendix` | Anhang, z. B. `include "chapters/anhang.typ"`. Kapitel darin (`= …`) werden A, B, … nummeriert, Abbildungen/Tabellen A.1 usw. |
| `show-figures`, `show-tables`, `show-listings` | `auto` = Verzeichnis nur, wenn Abbildungen/Tabellen/Codeausschnitte vorhanden |
| `bibliography`, `citation-style` | `bibliography("references.bib")`, Stil (Standard `"ieee"`) |
| `ai-directory`, `ai-note` | Zeilen `([System Nr.], [Prompt], [Verwendung])` und Text unter der Tabelle. `none` → „Es wurde keine KI verwendet.“ |
| `declaration` | `(place:, date:, signature:)`. `date: auto` = Abgabedatum (`date`); `signature: image("unterschrift.png", width: 5cm)` |

`glossary`, `abbreviations` und `ai-directory` nehmen statt Daten auch fertigen Inhalt (`[...]`) an, der unverändert ausgegeben wird.

Die Reihenfolge der Teile ist fest vorgegeben (Anforderungen 3.2 Punkt 2):
Deckblatt → Sperrvermerk → Inhalts-, Abbildungsverzeichnis → Glossar → Tabellen-, Code-, Abkürzungs-, Symbolverzeichnis → **Text** → Literatur-, KI-, Rechtsquellen-, Anhangsverzeichnis → Ehrenwörtliche Erklärung.

## Hilfsfunktionen für Kapitel

```typst
#import "../provadis/lib.typ": ptable, flow

// Gitter mit farbiger Kopfzeile, die bei Seitenumbrüchen wiederholt wird,
// darunter „Fortsetzung auf der nächsten Seite“. Optional: fill, size (Standard 10 pt)
#figure(
  ptable(columns: (1cm, 3.5cm, 1fr), header: ([ID], [Requirement], [Description]),
    [F1], [Environment retrieval], [Provide the available environments.],
  ),
  caption: [Functional requirements (own representation).],
) <tab:functional>

// Nur Linien oben, unter der Kopfzeile und unten; Gruppen mit table.hline()
#figure(
  ptable(style: "booktabs", columns: (auto, auto, 1fr), header: ([ID], [Hyp.], [Defect]),
    [D1], [H1], [Missing element],
    table.hline(stroke: 0.4pt),
    [D6], [H2], [Broken transition],
  ),
  caption: [Seeded defects (own illustration).],
)

// Kästen mit Pfeilen
#figure(flow[Flutter Web][FastAPI Backend][PostgreSQL], caption: [...])
// Mit Code in einem Kasten ist kind: image nötig, sonst zählt sie als Codeausschnitt
#figure(flow[Frontend][`GET /links`], kind: image, caption: [...])

// Codeausschnitt, erscheint im Codeverzeichnis
#figure(```python
def hello(): ...
```, caption: [...]) <lst:hello>
```

Abkürzungen über [glossarium](https://typst.app/universe/package/glossarium): `@api` ergibt beim ersten Mal „Application Programming Interface (API)“, danach „API“. Mehrzahl `#glspl("api")`, Langform `#gls("api", first: true)`.

## Umgesetzte Anforderungen (3.2)

- A4, Ränder links/oben 3 cm, rechts/unten 2 cm
- Times New Roman 12 pt, Kapitelüberschriften 14 pt, Fußnoten 10 pt (Tabellen, Diagramme, Codeblöcke und Algorithmen ebenfalls 10 pt, Beschriftungen 12 pt)
- Blocksatz, automatische Silbentrennung, 1,5-facher Zeilenabstand
- Seitenzahlen: Deckblatt ohne, Vorspann `i, ii, …`, Text `1, 2, …`, Nachspann `I, II, …`
- Kopfzeile mit Kapitelname und Seitenzahl (die Fußzeile ist nur empfohlen)
- Deckblatt mit allen Pflichtangaben
- Glossar und Abkürzungen alphabetisch sortiert
- KI-Verzeichnis ist immer vorhanden; ohne Einträge steht dort „Es wurde keine KI verwendet.“
- Ehrenwörtliche Erklärung im vorgeschriebenen Wortlaut mit Ort und Datum

## Abstände

Alle Abstände leiten sich aus den Grundwerten in `src/layout.typ` ab: Zeilenabstand 1,5 Zeilen, Grundabstand 12 pt (unter Überschriften, halb als Zelleninnenabstand), Absatzabstand = Zeilenhöhe + Grundabstand (zwischen Absätzen, Listen, Zitaten, Tabellen, Abbildungen, Literatureinträgen; doppelt vor Kapiteln), Einzug 24 pt (Zitate, Begriffslisten).

## Nicht durch die Vorlage abgedeckt

- **Umfang** (ohne Deckblatt/Verzeichnisse): Praxisbericht 11 (10–12) Seiten, Bachelorarbeit 35 (30–40), Masterarbeit 80 (70–90).
- **Zitieren:** IEEE ist zulässig, die **Seitenangabe ist Pflicht** → `@key[p. 14]`. Bevorzugt ist Harvard in Fußnoten („Vgl. Weber (2020), S. 8.“).
- **Zitate:** wörtliche Zitate in Anführungszeichen, Paraphrasen ohne. Bei zwei Seiten „f.“, bei mehreren „ff.“.
- **Internetquellen:** URL und Abrufdatum (`urldate` in der `.bib`).
- **KI:** wörtliche KI-Übernahmen stehen \*in Asterisken\*, Fußnote z. B. „ChatGPT 1“; Paraphrasen „vgl. ChatGPT 1“; übernommene Strukturen per Fußnote an der Überschrift. Einträge je System durchnummerieren, in der Reihenfolge der Verwendung, mit dem Ausgangsprompt. Rein redaktionelle Überarbeitung muss nicht nachgewiesen werden.
- **Sperrvermerk** nur bei zwingend schützenswerten, nicht pseudonymisierbaren Firmeninformationen. Gutachter:innen, Plagiats- und KI-Prüfung müssen trotzdem möglich sein. Sonst ist der Vermerk nichtig oder die Arbeit gilt als nicht abgegeben.
- **Abgabe:** Praxisberichte im HVS hochladen. Bachelorarbeiten zusätzlich dreifach gebunden im Prüfungsamt abgeben.
