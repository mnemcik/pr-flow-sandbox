# pr-flow-sandbox

A throwaway repository for testing the `pr-workflow` plugin of https://github.com/mnemcik/claude-marketplace. Agent sessions open, review and merge issues and pull requests here to check the plugin's rules (https://github.com/mnemcik/claude-marketplace/issues/54). Nothing here is meant to be used, and the repository is archived once the tests are done.

`textkit` is a tiny shell tool the test issues change:

- `./textkit count <file>` prints the number of words in a file.
- `./textkit lines <file>` prints the number of lines in a file; a last line without a newline at its end counts.
- `./textkit clean <dir>` deletes the `*.tmp` files directly in a directory and prints each name.

`hooks/pre-commit` refuses a commit that adds a `*.tmp` file. Run the tests with `bash tests/run.sh`.
