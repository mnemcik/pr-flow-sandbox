#!/bin/bash
unset CDPATH
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
printf 'one melon\nmelon, ripe\nnothing\n' > "$t/a"; is "lines with the word" "$(tools/count-melon "$t/a")" 2
printf 'Melon pie\nMELON\none melon\n' > "$t/a"; is "lower case only" "$(tools/count-melon "$t/a")" 1
is "GREP_OPTIONS ignored" "$(GREP_OPTIONS=-i tools/count-melon "$t/a" 2> /dev/null)" 1
printf 'melons\nwatermelon\none melon\n' > "$t/a"; is "whole word only" "$(tools/count-melon "$t/a")" 1
printf 'melon melon\n' > "$t/a"; is "lines, not matches" "$(tools/count-melon "$t/a")" 1
printf 'melon\0melon\nz\0melon\n' > "$t/a"; is "NUL bytes don't split or cut a line" "$(tools/count-melon "$t/a")" 2
printf 'nothing\n' > "$t/b"; out=$(tools/count-melon "$t/b"); is "no match, exit code" $? 0; is "no match" "$out" 0
out=$(tools/count-melon "$t/none" 2> "$t/err"); is "missing file, exit code" $? 1; is "missing file, stdout" "$out" ""; is "missing file, stderr" "$(cat "$t/err")" "count-melon: no such file"
chmod 000 "$t/b"
if [ ! -r "$t/b" ]; then # root can read any file
  out=$(tools/count-melon "$t/b" 2> /dev/null); is "unreadable file, exit code" $? 1; is "unreadable file, stdout" "$out" ""
fi
[ $f = 0 ] && echo "count-melon: passed"; exit $f
