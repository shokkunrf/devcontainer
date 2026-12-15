#!/bin/bash

set -e

# Optional: Import test library
source dev-container-features-test-lib

# Definition specific tests
check "blender is found through PATH" test "$(command -v blender)" = /usr/local/bin/blender
check "blender runs Python in the background" blender --background --factory-startup --python-exit-code 1 --python-expr "import bpy"

# Report result
reportResults
