#!/usr/bin/env bash
# Fail when any SKILL.md reaches 20,000 bytes. After compaction Claude Code
# re-attaches each skill cut off at 20,000 characters, so anything past that
# point is lost for the rest of the session. Bytes >= characters, so checking
# bytes is the stricter test and needs no locale.
# Usage: bash tests/skill-size.sh
set -euo pipefail
limit=20000
cd "$(dirname "$0")/.."
fail=0
for f in skills/*/SKILL.md; do
  size=$(wc -c < "$f" | tr -d ' ')
  if [ "$size" -ge "$limit" ]; then
    echo "FAIL $f: $size bytes (limit $limit)"; fail=1
  fi
done
[ "$fail" -eq 0 ] && echo "ok: every SKILL.md under $limit bytes"
exit "$fail"
