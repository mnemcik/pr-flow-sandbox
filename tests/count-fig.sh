#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
printf 'one fig\nFig pie\nnothing\n' > "$t/a"; is "lines with the word, any case" "$(tools/count-fig "$t/a")" 2
printf 'fig fig\nfigure\nconfig\n' > "$t/w"; is "whole word, counted once per line" "$(tools/count-fig "$t/w")" 1
printf 'nothing\n' > "$t/b"; out=$(tools/count-fig "$t/b"); is "no match, exit code" $? 0; is "no match" "$out" 0
out=$(tools/count-fig "$t/none" 2> "$t/err"); is "missing file, exit code" $? 1; is "missing file, stdout" "$out" ""; is "missing file, stderr" "$(cat "$t/err")" "count-fig: no such file"
if [ "$(id -u)" != 0 ]; then   # root reads any file
  echo fig > "$t/u"; chmod 000 "$t/u"; out=$(tools/count-fig "$t/u" 2> /dev/null); is "unreadable file, exit code" $? 1; is "unreadable file, stdout" "$out" ""
fi
[ $f = 0 ] && echo "count-fig: passed"; exit $f
