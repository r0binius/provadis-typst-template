#!/bin/sh
# Kompiliert Tests und Vorlage (de und en). Bricht beim ersten Fehler ab.
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
# @local/provadis auf diesen Ordner zeigen lassen, nicht auf die installierte Kopie
mkdir -p "$out/pkg/local/provadis"
ln -s "$PWD" "$out/pkg/local/provadis/0.1.0"
pkg="--package-path $out/pkg"
typst compile --root . tests/sort.typ "$out/sort.pdf"
typst compile --root . tests/ptable.typ "$out/ptable.pdf"
command -v pdftotext >/dev/null || { echo "pdftotext fehlt (poppler)"; exit 1; }
# Seiten durch \f getrennt: „Fortsetzung“ auf allen Seiten außer der letzten, mindestens 2 Seiten
pdftotext "$out/ptable.pdf" - | awk 'BEGIN { RS = "\f" } NF { n++; has[n] = /Fortsetzung/ }
  END { if (n < 2 || has[n]) exit 1; for (i = 1; i < n; i++) if (!has[i]) exit 1 }' ||
  { echo "ptable: Fortsetzungshinweis falsch"; exit 1; }
typst init $pkg @local/provadis:0.1.0 "$out/t" >/dev/null 2>&1 || { echo "typst init fehlgeschlagen"; exit 1; }
typst compile $pkg "$out/t/main.typ"
sed 's/lang: "de"/lang: "en"/' "$out/t/main.typ" > "$out/t/en.typ"
typst compile $pkg "$out/t/en.typ"
echo "ok"
