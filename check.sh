#!/bin/sh
# Kompiliert alle Tests, das Gesamtdokument auf Deutsch und Englisch. Bricht beim ersten Fehler ab.
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
typst compile --root . tests/sort.typ "$out/sort.pdf"
typst compile --root . tests/ptable.typ "$out/ptable.pdf"
command -v pdftotext >/dev/null || { echo "pdftotext fehlt (poppler)"; exit 1; }
# Seiten durch \f getrennt: „Fortsetzung“ auf allen Seiten außer der letzten, mindestens 2 Seiten
pdftotext "$out/ptable.pdf" - | awk 'BEGIN { RS = "\f" } NF { n++; has[n] = /Fortsetzung/ }
  END { if (n < 2 || has[n]) exit 1; for (i = 1; i < n; i++) if (!has[i]) exit 1 }' ||
  { echo "ptable: Fortsetzungshinweis falsch"; exit 1; }
typst compile --root . --input lang=de tests/thesis.typ "$out/de.pdf"
typst compile --root . --input lang=en tests/thesis.typ "$out/en.pdf"
echo "ok"
