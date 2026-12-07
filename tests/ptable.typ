// Mehrseitige Tabelle: check.sh prüft per pdftotext, dass „Fortsetzung“ auf
// jeder Seite außer der letzten steht. Aufruf über ../check.sh
#import "../src/helpers.typ": ptable
#set text(lang: "de")
#ptable(columns: 2, header: ([Nr.], [Text]), ..range(120).map(i => ([#i], [x])).flatten())
