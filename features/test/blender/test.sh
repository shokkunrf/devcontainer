#!/bin/bash

set -e

# Optional: Import test library
source dev-container-features-test-lib

# Definition specific tests
check "blender is found through PATH" test "$(command -v blender)" = /usr/local/bin/blender
check "blender runs Python in the background" blender --background --factory-startup --python-exit-code 1 --python-expr "import bpy"
check "blender renders with EEVEE without a display" blender --background --factory-startup --python-exit-code 1 --python-expr "
import bpy
render = bpy.context.scene.render
render.engine = 'BLENDER_EEVEE'
render.resolution_x = render.resolution_y = 64
render.filepath = '/tmp/eevee.png'
bpy.ops.render.render(write_still=True)
"
check "the rendered image exists" test -s /tmp/eevee.png

# Report result
reportResults
