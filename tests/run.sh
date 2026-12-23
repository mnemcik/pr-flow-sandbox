#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
echo "one two three" > "$t/a.txt"; is count "$(./textkit count "$t/a.txt")" 3
printf 'a\n\nb\n' > "$t/l.txt"; is lines "$(./textkit lines "$t/l.txt")" 3
printf 'a\nb' > "$t/l.txt"; is "lines, no newline at the end" "$(./textkit lines "$t/l.txt")" 2
: > "$t/l.txt"; is "lines, empty file" "$(./textkit lines "$t/l.txt")" 0; rm "$t/l.txt"
want=$(./textkit count "$t/none" 2>&1; echo "exit $?")
is "lines, missing file" "$(./textkit lines "$t/none" 2>&1; echo "exit $?")" "$want"
is "lines, missing file: message" "$want" "$(printf 'textkit: no such file\nexit 1')"
is "lines, missing file: stdout" "$(./textkit lines "$t/none" 2>/dev/null)" ""
touch "$t/x.tmp"; is clean "$(./textkit clean "$t")" x.tmp; is "clean deletes" "$(ls "$t")" a.txt
[ $f = 0 ] && echo "all tests passed"; exit $f
