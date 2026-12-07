#!/usr/bin/env bash
# Verifies the integrity and consistency of the legal source bundled with the skill.
# Usage: bash scripts/verify-source.sh   (run from the repository root)
set -u

SKILL_DIR="skills/lgpd-sentinel"
REF_DIR="$SKILL_DIR/references"
PDF_GLOB="$REF_DIR/fonte/L13709compilado-planalto-*.pdf"
TXT="$REF_DIR/lei-13709-texto-compilado.txt"
FONTE="$REF_DIR/FONTE.md"
SKILL_MD="$SKILL_DIR/SKILL.md"

fail=0
ok()   { printf '  ok   %s\n' "$1"; }
bad()  { printf '  FAIL %s\n' "$1"; fail=1; }

echo "Checking legal source in $REF_DIR"

# 1. The source PDF exists exactly once
pdfs=( $PDF_GLOB )
if [ "${#pdfs[@]}" -ne 1 ] || [ ! -f "${pdfs[0]}" ]; then
  bad "expected exactly one source PDF matching $PDF_GLOB"
  echo "Result: FAILED"; exit 1
fi
PDF="${pdfs[0]}"
ok "source PDF found: $(basename "$PDF")"

# 2. SHA-256 of the PDF matches the hash recorded in FONTE.md
expected=$(grep -i 'SHA-256' "$FONTE" | grep -o -E '[0-9a-f]{64}' | head -n1)
actual=$(sha256sum "$PDF" | cut -d' ' -f1)
if [ -z "$expected" ]; then
  bad "no SHA-256 found in FONTE.md"
elif [ "$expected" = "$actual" ]; then
  ok "PDF SHA-256 matches FONTE.md ($actual)"
else
  bad "PDF SHA-256 differs from FONTE.md (expected $expected, got $actual)"
fi

# 3. Extracted text carries the up-to-date art. 55-A wording (Lei 15.352/2026)
if grep -q -E '^Art\. 55-A\. Fica criada a Agência Nacional de Proteção de Dados' "$TXT"; then
  ok "art. 55-A says \"Agência Nacional de Proteção de Dados\""
else
  bad "art. 55-A does not say \"Agência Nacional de Proteção de Dados\" (text may be outdated)"
fi

# 4. The text lists the amending law the docs claim as the latest
if grep -q 'Lei nº 15.352, de 2026' "$TXT"; then
  ok "text contains amendments by Lei 15.352/2026"
else
  bad "text has no reference to Lei 15.352/2026"
fi

# 5. Key articles the skill cites exist in the text
missing=0
for art in 5º 6º 7º 9º 11 15 16 18 33 37 38 39 41 46 47 48 49 50 52 55-A; do
  grep -q -E "^Art\. ${art}[.º ]" "$TXT" || { bad "article $art not found in text"; missing=1; }
done
[ "$missing" -eq 0 ] && ok "all cited articles are present in the text"

# 6. SKILL.md: frontmatter name matches folder, and it points to the source PDF actually bundled
name=$(sed -n 's/^name: *//p' "$SKILL_MD" | head -n1 | tr -d '\r')
if [ "$name" = "$(basename "$SKILL_DIR")" ]; then
  ok "SKILL.md name matches folder ($name)"
else
  bad "SKILL.md name '$name' does not match folder '$(basename "$SKILL_DIR")'"
fi
if grep -q "$(basename "$PDF")" "$SKILL_MD"; then
  ok "SKILL.md references the bundled PDF"
else
  bad "SKILL.md does not reference $(basename "$PDF")"
fi

# 7. Line endings: no CRLF in the legal text (it would change what the skill reads)
if grep -q $'\r' "$TXT"; then
  bad "CRLF line endings found in $TXT"
else
  ok "legal text uses LF line endings"
fi

# 8. Report-export assets referenced by SKILL.md exist
for asset in logo.svg logo.png report-template.html; do
  if [ -s "$SKILL_DIR/assets/$asset" ] && grep -q "assets/$asset" "$SKILL_MD"; then
    ok "asset $asset exists and is referenced by SKILL.md"
  else
    bad "asset $asset is missing, empty or not referenced by SKILL.md"
  fi
done

# 9. The closing line is present in SKILL.md and in the export template
closing="Indícios, não certificação."
for f in "$SKILL_MD" "$SKILL_DIR/assets/report-template.html"; do
  if grep -qF "$closing" "$f"; then
    ok "closing line present in $(basename "$f")"
  else
    bad "closing line '$closing' missing in $(basename "$f")"
  fi
done

echo
if [ "$fail" -eq 0 ]; then echo "Result: OK"; else echo "Result: FAILED"; fi
exit "$fail"
