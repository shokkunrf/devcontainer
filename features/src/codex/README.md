# codex

Installs [Codex CLI](https://github.com/openai/codex) from the package in its GitHub Release, checked against the release's `codex-package_SHA256SUMS`.

## Usage

```json
"features": {
    "ghcr.io/shokkunrf/devcontainer-features/codex": {}
}
```

## Options

| Option | Description | Default |
| --- | --- | --- |
| `version` | Codex version to install, such as `0.177.4`, or `latest` | `latest` |

## Requirements

- `curl`, `tar` and `sha256sum` must be available in the container
- Linux x86_64 or aarch64

## Notes

The package is installed in `/usr/local/codex`, with `codex` linked from `/usr/local/bin`, so that mounting `~/.codex` to keep credentials does not hide it. Codex does not update itself in this layout: change `version` and rebuild the container to update it.
