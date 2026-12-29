#!/bin/sh
# Create a new deal archive: copy the 8 case-tpl-* templates from templates/ into
# <cases_root>/<Customer>/<Need>/ and fill the header fields of 00-case.md.
# Usage: ./scripts/new-case.sh "<Customer>" "<Need>" [cases_root]
set -eu

if [ $# -lt 2 ]; then
  echo "Usage: $0 \"<Customer>\" \"<Need>\" [cases_root]" >&2
  exit 1
fi

CUSTOMER="$1"
NEED="$2"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [ $# -ge 3 ] && [ -n "$3" ]; then
  CASES_DIR="$3"
elif [ -n "${FDJ_CASES_DIR:-}" ]; then
  CASES_DIR="$FDJ_CASES_DIR"
else
  CASES_DIR="$HOME/sales-cases"
fi
TPL="$ROOT/templates"
DEST="$CASES_DIR/$CUSTOMER/$NEED"

if [ -d "$DEST" ]; then
  echo "Already exists: $DEST (not overwriting). Pick another name or keep working inside it." >&2
  exit 1
fi

mkdir -p "$DEST"
for f in 00-case 01-evidence 02-judgment 03-action-card 04-retro 05-rules 06-people-promises 07-delivery-payment; do
  cp "$TPL/case-tpl-$f.md" "$DEST/$f.md"
done

TODAY="$(date +%F)"
awk -v c="$CUSTOMER" -v n="$NEED" -v d="$TODAY" '
  {
    gsub(/<Customer>/, c)
    gsub(/<Need>/, n)
    gsub(/<YYYY-MM-DD>/, d)
    print
  }
' "$TPL/case-tpl-00-case.md" > "$DEST/00-case.md"

INDEX="$CASES_DIR/INDEX.md"
if [ ! -f "$INDEX" ]; then
  cat > "$INDEX" <<'IDX'
# Deal archive index (all active deals at a glance)

> Read this first before starting work. Update the row for the active deal whenever you update its file. Column guide: templates/case-index-template.md.

| Customer · Need | Stage | Blocker | Next checkpoint | Last updated | Next move |
|---|---|---|---|---|---|
IDX
fi

if ! grep -qF "| $CUSTOMER · $NEED |" "$INDEX"; then
  printf '| %s · %s | Discovery | Unverified | %s | %s | Confirm next step |\n' "$CUSTOMER" "$NEED" "$TODAY" "$TODAY" >> "$INDEX"
fi

echo "Created: $DEST"
echo "Indexed: $INDEX"
echo "Next: open 00-case.md to fill stage / key people / next move. Keep raw materials in a local _local/ folder (never upload customer secrets)."
