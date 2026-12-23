#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp); trap 'rm -f "$t"' EXIT
printf "ab\n" > "$t"; [ "$(tools/upper "$t")" = AB ] || exit 1; : > "$t"; [ "$(tools/upper "$t")" = "(empty)" ] || exit 1; tools/upper "$t.none" 2>/dev/null; [ $? = 1 ] && echo "upper: passed"
