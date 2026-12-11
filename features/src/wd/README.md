# wd

Installs the [wd](https://github.com/shokkunrf/wd) v2 that runs inside wd workspace containers, and puts `/usr/local/wd` first in `PATH`, so `gh` goes through wd. wd generates this configuration for its workspaces.

## Usage

```json
{
  "features": {
    "ghcr.io/shokkunrf/devcontainer-features/wd:2": {
      "version": "v2.0.0"
    }
  }
}
```

## Options

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `version` | string | `"latest"` | A wd Release tag of v2 or later (e.g., `v2.0.0`), or `latest` when the latest Release is v2 or later. |

## Requirements

- Linux x86_64
- `curl` or `wget`, and CA certificates

## wd v1

1.x installs wd v1 as a CLI to run in the container. Keep `:1` for that.
