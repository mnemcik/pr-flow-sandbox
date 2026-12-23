# pr-flow-sandbox

A throwaway repository for testing the `pr-workflow` plugin of https://github.com/mnemcik/claude-marketplace. Agent sessions open, review and merge issues and pull requests here to check the plugin's rules (https://github.com/mnemcik/claude-marketplace/issues/54). Nothing here is meant to be used, and the repository is archived once the tests are done.

`textkit` is a tiny shell tool the test issues change:

- `./textkit count <file>` prints the number of words in a file.
- `./textkit clean <dir> --yes` deletes the `*.tmp` files directly in a directory and prints each name. With `--print` added it prints the names and deletes nothing. Without `--yes` it is refused with exit code 3.

`hooks/pre-commit` refuses a commit that adds a `*.tmp` file. Run the tests with `bash tests/run.sh`.
