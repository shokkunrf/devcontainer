#!/bin/bash

set -e

# Optional: Import test library
source dev-container-features-test-lib

# Definition specific tests
check "agy is installed" agy --version
check "agy is linked from /usr/local/bin" test -x /usr/local/bin/agy
check "agy is owned by the user so that it can update itself" test -O "$(readlink -f /usr/local/bin/agy)"

# Report result
reportResults
