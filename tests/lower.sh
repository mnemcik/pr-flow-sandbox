#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp); trap 'rm -f "$t"' EXIT
printf "AB\n" > "$t"; [ "$(tools/lower "$t")" = ab ] || exit 1; : > "$t"; [ -z "$(tools/lower "$t")" ] || exit 1; tools/lower "$t.none" 2>/dev/null; [ $? = 1 ] && echo "lower: passed"
