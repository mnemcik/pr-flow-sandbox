#!/bin/bash
cd "$(dirname "$0")/.." || exit 1
m=$PWD/tools/maxnum; t=$(mktemp -d); trap 'rm -rf "$t"' EXIT; f=0
is() { [ "$2" = "$3" ] || { printf 'FAIL: maxnum %s (got %q, want %q)\n' "$1" "$2" "$3"; f=1; }; }
# max <name> <file content, as a printf format> <wanted stdout>: also wants exit code 0 and nothing on stderr.
max() {
  printf -- "$2" > "$t/in"; "$m" "$t/in" > "$t/out" 2> "$t/err"; is "$1: exit code" $? 0
  is "$1" "$(cat "$t/out")" "$3"; is "$1: stderr" "$(cat "$t/err")" ""
}

# Rule 1: the largest whole number, as a bare number.
max "plain numbers" '3\n12\n7\n' 12
max "negative numbers and a blank line" '-5\n-3\n\n' -3
max "a word is left out" '0\nabc\n' 0
# -5 is the only number here, so any line wrongly counted would win.
max "a plus sign is left out" '-5\n+12\n' -5
for l in 12.5 1e3 '4 5' '- 3' --3 '\t9' '9\t'; do max "'$l' is left out" "-5\n$l\n" -5; done
max "a NUL byte after the digits is left out" '-5\n9\0abc\n9\0\n' -5
max "spaces around a number" '3\n  12  \n7\n' 12
max "Windows line endings" '3\r\n12\r\n7\r\n' 12
max "leading zeros are kept" '3\n0012\n7\n' 0012
max "no newline at the end" '3\n12' 12
max "an empty file" '' ''
max "no whole number" 'abc\n\n' ''

# Bytes that aren't valid text in the user's locale don't stop the tool (any installed UTF-8 locale will do).
u=$(locale -a | grep -iE '^(en_US|C)\.utf-?8$' | sort -r | head -n 1)
export LC_ALL="${u:-C}"; max "a byte that isn't UTF-8 is left out" '3\n\3779\n5\n' 5; unset LC_ALL

# A file named "-" is read, not standard input.
echo 5 > "$t/-"; is 'a file named "-"' "$(cd "$t" && echo 99 | "$m" -)" 5

# A failing step shows in the exit code.
mkdir "$t/bin"; printf '#!/bin/bash\nexit 3\n' > "$t/bin/sort"; chmod +x "$t/bin/sort"
PATH="$t/bin:$PATH" "$m" "$t/in" > /dev/null; is "a failing sort: exit code" $? 3

# Rule 2: a missing file is refused.
"$m" "$t/none" > "$t/out" 2> "$t/err"; is "missing file: exit code" $? 1
is "missing file: stderr" "$(cat "$t/err")" "maxnum: no such file"
is "missing file: stdout" "$(cat "$t/out")" ""

[ $f = 0 ] && echo "maxnum: passed"; exit $f
