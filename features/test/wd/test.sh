#!/bin/bash

set -e

# Optional: Import test library
source dev-container-features-test-lib

# Definition specific tests
check "wd is the scenario's version" test "$(/usr/local/wd/wd --version)" = "2.0.0-rc.1"
check "wd is found through PATH" test "$(command -v wd)" = /usr/local/wd/wd
check "gh is the shim through PATH" test "$(command -v gh)" = /usr/local/wd/gh

# Report result
reportResults
