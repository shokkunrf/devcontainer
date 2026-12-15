#!/bin/bash

set -e

# Optional: Import test library
source dev-container-features-test-lib

# Definition specific tests
# Runs first, since running codex creates ~/.codex.
check "no .codex directory" bash -c "[ ! -d ~/.codex ]"
check "codex is installed" codex --version
check "codex is found through PATH" test "$(command -v codex)" = /usr/local/bin/codex

# Report result
reportResults
