#!/usr/bin/env bash
# Docs consistency: spec status headers agree with the Index, ADRs are indexed,
# relative markdown links resolve. Exits non-zero on the first category with failures.
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
err() { echo "FAIL: $*"; fail=1; }

# 1. Every spec folder is in the Index and its three files share one status.
for d in specs/[0-9][0-9][0-9]-*/; do
  [ -d "$d" ] || continue
  n=$(basename "$d"); num=${n%%-*}
  grep -q "\[$num\]($n/" specs/README.md || err "$n missing from specs/README.md Index"
  st=""
  for f in requirements design tasks; do
    [ -f "$d$f.md" ] || continue
    s=$(grep -o '\*\*Status:\*\* [a-z-]*' "$d$f.md" | head -1 | awk '{print $2}')
    [ -n "$s" ] || { err "$d$f.md has no **Status:** line"; continue; }
    # requirements.md may be `approved` while design/tasks are still `draft`
    [ "$f" = requirements ] && { st=$s; continue; }
    [ "$st" = approved ] && [ "$s" = draft ] && continue
    [ -n "$st" ] && [ "$s" != "$st" ] && err "$d$f.md status '$s' differs from requirements.md '$st'"
  done
done

# 2. Every ADR file is in the ADR index.
for f in docs/adr/[0-9][0-9][0-9][0-9]-*.md; do
  [ -f "$f" ] || continue
  grep -q "$(basename "$f")" docs/adr/README.md || err "$(basename "$f") missing from docs/adr/README.md"
done

# 3. Relative links in markdown resolve.
tmp=$(mktemp)
while IFS= read -r md; do
  dir=$(dirname "$md")
  grep -o '](\([^)#: ]*\))' "$md" | sed 's/^](//; s/)$//' | while read -r link; do
    [ -z "$link" ] && continue
    [ -e "$dir/$link" ] || echo "FAIL: broken link in $md -> $link"
  done
done < <(find . -name '*.md' -not -path './node_modules/*' -not -path './.git/*') | tee "$tmp"
[ -s "$tmp" ] && fail=1; rm -f "$tmp"

[ $fail -eq 0 ] && echo "check-docs: PASS" || { echo "check-docs: FAIL"; exit 1; }
