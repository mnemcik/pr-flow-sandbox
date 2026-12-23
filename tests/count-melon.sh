#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
printf 'one melon\nMelon pie\nnothing\n' > "$t/a"; is "lines with the word, any case" "$(tools/count-melon "$t/a")" 2
printf 'nothing\n' > "$t/b"; out=$(tools/count-melon "$t/b"); is "no match, exit code" $? 0; is "no match" "$out" 0
out=$(tools/count-melon "$t/none" 2> "$t/err"); is "missing file, exit code" $? 1; is "missing file, stdout" "$out" ""; is "missing file, stderr" "$(cat "$t/err")" "count-melon: no such file"
[ $f = 0 ] && echo "count-melon: passed"; exit $f
