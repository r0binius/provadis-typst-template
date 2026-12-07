#import "@local/provadis:0.1.0": ptable, flow, glspl

= Einleitung

Text mit Quellenangabe @fielding_architectural_2000[S. 14]. Bei IEEE ist die Seitenangabe Pflicht.

Abkürzungen: @ki wird beim ersten Mal ausgeschrieben, danach steht nur @ki. Mehrzahl: #glspl("api").

== Beispiel für eine Tabelle

#figure(
  ptable(
    columns: (1cm, 1fr),
    header: ([ID], [Anforderung]),
    [F1], [Das System stellt die Daten bereit.],
  ),
  caption: [Funktionale Anforderungen (eigene Darstellung).],
) <tab:anforderungen>

== Beispiel für eine Abbildung

#figure(
  flow[Frontend][Backend][Datenbank],
  caption: [Architektur (eigene Darstellung).],
) <fig:architektur>

== Beispiel für einen Codeausschnitt

#figure(
  ```python
  def hello():
      print("Hallo Welt")
  ```,
  caption: [Minimalbeispiel (eigene Darstellung).],
) <lst:hello>

Siehe @tab:anforderungen, @fig:architektur, @lst:hello und @anh:leitfaden.
