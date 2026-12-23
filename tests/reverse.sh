#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp); trap 'rm -f "$t"' EXIT
printf "a\nb\n" > "$t"; [ "$(tools/reverse "$t")" = "$(printf "b\na")" ] || exit 1; tools/reverse "$t.none" 2>/dev/null; [ $? = 3 ] && echo "reverse: passed"
