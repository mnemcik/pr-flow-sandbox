#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
printf 'a grape\ngrape and grape\npear\ngrape' > "$t/a.txt"
is "counts lines, not words" "$(./tools/count-grape "$t/a.txt")" 3
printf 'Grape\nGRAPE\ngrape\n' > "$t/a.txt"; is "lower case only" "$(./tools/count-grape "$t/a.txt")" 1
printf 'grapefruit\ngrapes\na grape, ripe\n' > "$t/a.txt"; is "whole word" "$(./tools/count-grape "$t/a.txt")" 1
echo pear > "$t/a.txt"; out=$(./tools/count-grape "$t/a.txt"); is "no match: exit code" "$?" 0; is "no match: stdout" "$out" 0
out=$(./tools/count-grape "$t/none" 2>"$t/err"); is "missing file: exit code" "$?" 1
is "missing file: stdout" "$out" ""; is "missing file: stderr" "$(cat "$t/err")" "count-grape: no such file"
printf 'Grape\ngrape\n' > "$t/a.txt"; is "GREP_OPTIONS ignored" "$(GREP_OPTIONS=-i ./tools/count-grape "$t/a.txt" 2>/dev/null)" 1
if [ "$(id -u)" != 0 ]; then # root can read any file
  chmod 000 "$t/a.txt"; out=$(./tools/count-grape "$t/a.txt" 2>/dev/null); is "unreadable file: exit code" "$?" 1; is "unreadable file: stdout" "$out" ""
fi
[ $f = 0 ] && echo "all tests passed"; exit $f
