#!/bin/sh
# References:
#   - https://github.com/openai/codex
#   - https://github.com/openai/codex/releases

set -eu

echo "Activating feature 'codex'"

VERSION="${VERSION:-latest}"
# Outside the home directory, so that mounting ~/.codex for credentials does not hide the binary.
INSTALL_DIR="/usr/local/codex"

case "$(uname -m)" in
    x86_64)  TARGET="x86_64-unknown-linux-musl" ;;
    aarch64) TARGET="aarch64-unknown-linux-musl" ;;
    *)
        echo "ERROR: Unsupported architecture: $(uname -m)"
        exit 1
        ;;
esac

for cmd in curl tar sha256sum; do
    if ! command -v "$cmd" >/dev/null; then
        echo "ERROR: $cmd is required but was not found!"
        exit 1
    fi
done

if [ "$VERSION" = "latest" ]; then
    latest_url="$(curl -fsSLI -o /dev/null -w '%{url_effective}' https://github.com/openai/codex/releases/latest)"
    VERSION="${latest_url##*/rust-v}"
fi
case "$VERSION" in
    *[!0-9A-Za-z.-]*) VERSION_OK=false ;;
    [0-9]*.[0-9]*.[0-9]*) VERSION_OK=true ;;
    *) VERSION_OK=false ;;
esac
if [ "$VERSION_OK" != true ]; then
    echo "ERROR: version must be X.Y.Z or latest, got: $VERSION"
    exit 1
fi

BASE_URL="https://github.com/openai/codex/releases/download/rust-v${VERSION}"
ASSET="codex-package-${TARGET}.tar.gz"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

curl -fsSL -o "$TMP_DIR/$ASSET" "$BASE_URL/$ASSET"
curl -fsSL -o "$TMP_DIR/SHA256SUMS" "$BASE_URL/codex-package_SHA256SUMS"
expected="$(awk -v asset="$ASSET" '$2 == asset { print $1 }' "$TMP_DIR/SHA256SUMS")"
if [ -z "$expected" ]; then
    echo "ERROR: $ASSET is not listed in codex-package_SHA256SUMS of $VERSION"
    exit 1
fi
(cd "$TMP_DIR" && printf '%s  %s\n' "$expected" "$ASSET" | sha256sum -c -)

rm -rf "$INSTALL_DIR"
mkdir -p "$INSTALL_DIR"
tar -xzf "$TMP_DIR/$ASSET" -C "$INSTALL_DIR"
# The archive keeps the uid of its builder, which may be another user in the container.
chown -R root:root "$INSTALL_DIR"
ln -sf "$INSTALL_DIR/bin/codex" /usr/local/bin/codex

echo "Codex CLI $VERSION installed successfully!"
