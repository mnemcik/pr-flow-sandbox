#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
printf 'one mango\nmango pie\nmangoxyz\nmango mango\nnothing\n' > "$t/a"; is "lines with the word" "$(tools/count-mango "$t/a")" 3
chmod 000 "$t/a"; if ! [ -r "$t/a" ]; then tools/count-mango "$t/a" > "$t/out" 2>/dev/null; is "unreadable file, exit code" $? 1; is "unreadable file, stdout" "$(cat "$t/out")" ""; fi
printf 'nothing\n' > "$t/b"; out=$(tools/count-mango "$t/b"); is "no match, exit code" $? 0; is "no match" "$out" 0
out=$(tools/count-mango "$t/none" 2> "$t/err"); is "missing file, exit code" $? 1; is "missing file, stdout" "$out" ""; is "missing file, stderr" "$(cat "$t/err")" "count-mango: no such file"
[ $f = 0 ] && echo "count-mango: passed"; exit $f
