#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
echo "one two three" > "$t/a.txt"; is count "$(./textkit count "$t/a.txt")" 3
printf 'one two\nthree\n' > "$t/a.txt"; is first "$(./textkit first "$t/a.txt")" "one two"
out=$(./textkit first "$t/none" 2>"$t/err"); is "first missing: exit code" "$?" 1
is "first missing: stdout" "$out" ""; is "first missing: stderr" "$(cat "$t/err")" "textkit: no such file"; rm "$t/err"
touch "$t/x.tmp"; is clean "$(./textkit clean "$t")" x.tmp; is "clean deletes" "$(ls "$t")" a.txt
bash tests/count-grape.sh > "$t/out" || { cat "$t/out"; f=1; }
bash tests/count-melon.sh > "$t/out" || { cat "$t/out"; f=1; }
[ $f = 0 ] && echo "all tests passed"; exit $f
