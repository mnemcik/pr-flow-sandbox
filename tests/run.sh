#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
echo "one two three" > "$t/a.txt"; is count "$(./textkit count "$t/a.txt")" 3
touch "$t/x.tmp"
for o in "" --print; do
  is "clean $o without --yes: stdout" "$(./textkit clean "$t" $o 2>/dev/null)" ""
  is "clean $o without --yes: message" "$(./textkit clean "$t" $o 2>&1 >/dev/null)" "textkit: clean deletes files; add --yes to confirm"
  ./textkit clean "$t" $o >/dev/null 2>&1; is "clean $o without --yes: exit code" $? 3
  is "clean $o without --yes keeps files" "$(ls "$t")" $'a.txt\nx.tmp'
done
for o in "--yes --print" "--print --yes"; do
  is "clean $o" "$(./textkit clean "$t" $o)" x.tmp; is "clean $o keeps files" "$(ls "$t")" $'a.txt\nx.tmp'
done
is "clean --yes" "$(./textkit clean "$t" --yes)" x.tmp; is "clean deletes" "$(ls "$t")" a.txt
[ $f = 0 ] && echo "all tests passed"; exit $f
