#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
echo "one two three" > "$t/a.txt"; is count "$(./textkit count "$t/a.txt")" 3
printf 'one\n\n# two\n \nlast' > "$t/a.txt"; is entries "$(./textkit entries "$t/a.txt")" 4
: > "$t/a.txt"; is "entries, empty file" "$(./textkit entries "$t/a.txt"; echo "exit $?")" $'0\nexit 0'
is "entries, missing file" "$(./textkit entries "$t/none" 2>&1; echo "exit $?")" $'textkit: no such file\nexit 1'
is "entries, missing file as count" "$(./textkit entries "$t/none" 2>&1; echo $?)" "$(./textkit count "$t/none" 2>&1; echo $?)"
is "entries, message on stderr" "$(./textkit entries "$t/none" 2>/dev/null)" ""
touch "$t/x.tmp"; is clean "$(./textkit clean "$t")" x.tmp; is "clean deletes" "$(ls "$t")" a.txt
[ $f = 0 ] && echo "all tests passed"; exit $f
