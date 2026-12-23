# Spec: `textkit lines`

Issue: https://github.com/mnemcik/pr-flow-sandbox/issues/1

## Rules

1. `./textkit lines <file>` prints the number of lines in the file, as a bare number.
2. A missing file is refused as `count` refuses it: the same message on stderr, exit code 1.
3. `tests/run.sh` covers rules 1 and 2.

## Decisions within the agreement

- Rule 1: a last line without a newline at its end counts as a line; an empty file gives 0. ([decision](https://github.com/mnemcik/pr-flow-sandbox/issues/1#issuecomment-8011666627))
