# Spec: `tools/nums`

Issue: https://github.com/mnemcik/pr-flow-sandbox/issues/17

## Rules

1. `tools/nums <file>` prints the lines that hold only digits, with an optional minus sign in front, in the file's order.
2. A missing file is refused: `nums: no such file` on stderr, exit code 1.
3. `tests/nums.sh` covers rules 1 and 2.
