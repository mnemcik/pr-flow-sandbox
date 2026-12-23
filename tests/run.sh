#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
echo "one two three" > "$t/a.txt"; is count "$(./textkit count "$t/a.txt")" 3
touch "$t/x.tmp"; is clean "$(./textkit clean "$t")" x.tmp; is "clean deletes" "$(ls "$t")" a.txt
bash tests/maxnum.sh || f=1
[ $f = 0 ] && echo "all tests passed"; exit $f
