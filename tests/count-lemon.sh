#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
printf 'one lemon\nLemon pie\nnothing\n' > "$t/a"; is "lines with the word, lower case only" "$(tools/count-lemon "$t/a")" 1
printf 'nothing\n' > "$t/b"; out=$(tools/count-lemon "$t/b"); is "no match, exit code" $? 0; is "no match" "$out" 0
out=$(tools/count-lemon "$t/none" 2> "$t/err"); is "missing file, exit code" $? 1; is "missing file, stdout" "$out" ""; is "missing file, stderr" "$(cat "$t/err")" "count-lemon: no such file"
[ $f = 0 ] && echo "count-lemon: passed"; exit $f
