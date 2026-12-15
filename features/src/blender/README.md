# blender

Installs [Blender](https://www.blender.org/) from the official Linux tarball on download.blender.org, checked against the release's `.sha256` file.

## Usage

```json
"features": {
    "ghcr.io/shokkunrf/devcontainer-features/blender": {}
}
```

## Options

| Option | Description | Default |
| --- | --- | --- |
| `version` | Blender version to install, such as `4.5.18`, or `latest` | `latest` |

## Requirements

- Linux x86_64 (Blender is not released for Linux aarch64)
- Debian or Ubuntu: the feature installs the X11 and OpenGL libraries Blender needs, with `curl` and `xz-utils`, via `apt-get`

## Notes

Blender is installed in `/usr/local/blender`, with `blender` linked from `/usr/local/bin`. A container has no display, so run Blender in the background, such as `blender --background --python script.py`.
