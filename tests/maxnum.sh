#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp); trap 'rm -f "$t"' EXIT
printf "3\n12\n7\n" > "$t"; [ "$(tools/maxnum "$t")" = 12 ] || exit 1; tools/maxnum "$t.none" 2>/dev/null; [ $? = 1 ] && echo "maxnum: passed"
