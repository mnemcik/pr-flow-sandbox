#!/bin/bash
unset CDPATH; cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
printf 'one lime\nlime lime\nnothing\nlime' > "$t/a"; is "lines, not matches" "$(tools/count-lime "$t/a")" 3
printf 'Lime pie\nLIME\nlime\n' > "$t/a"; is "lower case only" "$(tools/count-lime "$t/a")" 1
is "GREP_OPTIONS ignored" "$(GREP_OPTIONS=-i tools/count-lime "$t/a" 2> /dev/null)" 1
printf 'limes\nsublime\na lime, ripe\n' > "$t/a"; is "whole word" "$(tools/count-lime "$t/a")" 1
printf 'lime\0lime\nlime\n' > "$t/a"; is "NUL bytes" "$(tools/count-lime "$t/a")" 2
printf 'nothing\n' > "$t/b"; out=$(tools/count-lime "$t/b"); is "no match, exit code" $? 0; is "no match" "$out" 0
out=$(tools/count-lime "$t/none" 2> "$t/err"); is "missing file, exit code" $? 1; is "missing file, stdout" "$out" ""; is "missing file, stderr" "$(cat "$t/err")" "count-lime: no such file"
echo lime > "$t/c"; chmod 000 "$t/c"
if [ -r "$t/c" ]; then echo "count-lime: unreadable file not tested (running as root)"
else out=$(tools/count-lime "$t/c" 2> /dev/null); is "unreadable file, exit code" $? 1; is "unreadable file, stdout" "$out" ""; fi
[ $f = 0 ] && echo "count-lime: passed"; exit $f
