#!/usr/bin/env bash
# Builds function-first-explorer.md, the single-file copy of the skill.
# Source of truth is SKILL.md + okf/ — never edit the output by hand.
# Usage: bash scripts/build-single.sh [output]   (default: function-first-explorer.md)
set -euo pipefail
cd "$(dirname "$0")/.."
OUT="${1:-function-first-explorer.md}"; B=okf
strip(){ tr -d '\r' < "$1" | awk 'NR==1&&$0=="---"{f=1;next} f&&$0=="---"{f=0;next} !f'; }
{
echo "# Function-First Explorer: single-file skill"; echo
echo "You explore any codebase function by function — symbols, then signatures, then call edges, then only the needed bodies with comments treated as unverified claims. Everything needed is in this file: it works on its own in any model, with whatever symbol, AST and search tools your host offers on the target code. Never guess an edge you cannot resolve; label it unresolved."
echo
echo "**Live OKF bundle** (source of truth): https://raw.githubusercontent.com/frypan05/TLDR-OKF/main/okf/ — this file is a build of it. If you can fetch URLs and the run needs files not included here, fetch \`index.md\` first, then \`workflows/operating-procedure.md\`, and read only what the procedure names. If you cannot fetch URLs, ignore this paragraph; nothing below depends on it."
echo; echo "---"; echo; strip SKILL.md
done_op=0
for f in "$B"/workflows/operating-procedure.md "$B"/concepts/*.md "$B"/workflows/*.md "$B"/strategies/*.md "$B"/limitations/*.md "$B"/guides/report-template.md "$B"/guides/usage-examples.md; do
  [ "$(basename "$f")" = "index.md" ] && continue
  if [ "$(basename "$f")" = "operating-procedure.md" ]; then [ "$done_op" = 1 ] && continue; done_op=1; fi
  echo; echo "---"; echo; strip "$f"; done
} > "$OUT"
# Flatten bundle-internal links to their text so the file reads standalone.
sed -E 's/\[([^]]+)\]\((\.\.?\/|\/)[^)]*\)/\1/g' "$OUT" > "$OUT.tmp" && mv "$OUT.tmp" "$OUT"
echo "Wrote $OUT: ~$(( $(wc -c < "$OUT")/4 )) tokens"
