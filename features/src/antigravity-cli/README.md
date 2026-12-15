# antigravity-cli

Installs [Antigravity CLI](https://antigravity.google/product/antigravity-cli/) (`agy`) via the official installer.

## Usage

```json
"features": {
    "ghcr.io/shokkunrf/devcontainer-features/antigravity-cli": {}
}
```

## Requirements

- `curl` or `wget` must be available in the container
- `tar`, `sed` and `sha512sum` must be available in the container, for the installer
- `bash` must be available in the container
- Linux x86_64 or aarch64

## Notes

The installer always installs the latest version, in `~/.local/bin` of the remote user, and `agy` updates itself there. The feature links it from `/usr/local/bin/agy`.
