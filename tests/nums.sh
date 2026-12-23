#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp); trap 'rm -f "$t"' EXIT
printf "a\n12\n-3\n" > "$t"; [ "$(tools/nums "$t")" = "$(printf "12\n-3")" ] || exit 1; tools/nums "$t.none" 2>/dev/null; [ $? = 1 ] && echo "nums: passed"
