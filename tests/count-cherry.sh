#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
printf 'one cherry\nCherry pie\nnothing\n' > "$t/a"; is "lines with the word, any case" "$(tools/count-cherry "$t/a")" 2
printf 'cherryxyz\ncherry cherry\n' > "$t/c"; is "whole words, lines not matches" "$(tools/count-cherry "$t/c")" 1
chmod 000 "$t/c"; if ! [ -r "$t/c" ]; then tools/count-cherry "$t/c" > "$t/out" 2>/dev/null; is "unreadable file, exit code" $? 1; is "unreadable file, stdout" "$(cat "$t/out")" ""; fi
printf 'nothing\n' > "$t/b"; out=$(tools/count-cherry "$t/b"); is "no match, exit code" $? 0; is "no match" "$out" 0
out=$(tools/count-cherry "$t/none" 2> "$t/err"); is "missing file, exit code" $? 1; is "missing file, stdout" "$out" ""; is "missing file, stderr" "$(cat "$t/err")" "count-cherry: no such file"
[ $f = 0 ] && echo "count-cherry: passed"; exit $f
