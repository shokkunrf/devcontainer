#!/bin/bash

set -e

# Optional: Import test library
source dev-container-features-test-lib

# Definition specific tests
check "codex is the scenario's version" test "$(codex --version)" = "codex-cli 0.177.0"

# Report result
reportResults
