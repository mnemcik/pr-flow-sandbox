#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp); trap 'rm -f "$t"' EXIT
printf "a\nb\nc\nd\n" > "$t"; [ "$(tools/top3 "$t")" = "$(printf "a\nb\nc")" ] || exit 1; tools/top3 "$t.none" 2>/dev/null; [ $? = 1 ] && echo "top3: passed"
