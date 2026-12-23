#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { echo "FAIL: $1 (got '$2', want '$3')"; f=1; }; }
echo "one two three" > "$t/a.txt"; is count "$(./textkit count "$t/a.txt")" 3
touch "$t/x.tmp"; is clean "$(./textkit clean "$t")" x.tmp; is "clean deletes" "$(ls "$t")" a.txt
hook=$PWD/hooks/pre-commit; git init -q "$t/repo"
# Stages a new file named $1 in the test repo and prints the hook's exit code and message.
hook() { ( cd "$t/repo" && touch -- "$1" && git add -- "$1" && { m=$(bash "$hook" 2>&1); echo "$?${m:+ $m}"; git rm -qf --cached -- "$1"; rm -- "$1"; } ); }
refused="1 pre-commit: *.tmp and *.bak files are not committed"
is "hook refuses .bak" "$(hook a.bak)" "$refused"
is "hook refuses .tmp" "$(hook a.tmp)" "$refused"
is "hook allows other names" "$(hook a.bak.txt)" 0
[ $f = 0 ] && echo "all tests passed"; exit $f
