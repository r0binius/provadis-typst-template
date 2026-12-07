// Fehlschlag = Kompilierfehler. Aufruf über ../check.sh
#import "../src/lists.typ": _sorted
#assert.eq(
  _sorted(("Zeitplan": [], "Übergabe": [], "änderung": [], "Objekt": [])).map(((t, _)) => t),
  ("änderung", "Objekt", "Übergabe", "Zeitplan"),
)
