#!/bin/bash

set -e

# Optional: Import test library
source dev-container-features-test-lib

# Definition specific tests
check "blender is the scenario's version" bash -c "blender --background --version | grep -q '^Blender 4\.5\.18 '"

# Report result
reportResults
