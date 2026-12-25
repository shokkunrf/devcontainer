#!/bin/sh
# References:
#   - https://www.blender.org/download/
#   - https://download.blender.org/release/

set -eu

echo "Activating feature 'blender'"

VERSION="${VERSION:-latest}"
RELEASE_URL="https://download.blender.org/release"
INSTALL_DIR="/usr/local/blender"

if [ "$(uname -m)" != "x86_64" ]; then
    echo "ERROR: Unsupported architecture: $(uname -m). Blender is released for Linux x86_64 only"
    exit 1
fi

if [ "$VERSION" != "latest" ] && ! printf '%s\n' "$VERSION" | grep -qx '[0-9]\+\.[0-9]\+\.[0-9]\+'; then
    echo "ERROR: version must be X.Y.Z or latest, got: $VERSION"
    exit 1
fi

if ! command -v apt-get >/dev/null 2>&1; then
    echo "ERROR: apt-get is required to install the libraries Blender needs"
    exit 1
fi

# Blender links X11 and OpenGL libraries even when it runs in the background.
# It loads EGL only at run time, to render with EEVEE without a display.
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends \
    ca-certificates curl xz-utils \
    libegl1 libgl1 libice6 libsm6 libx11-6 libxext6 libxfixes3 libxi6 libxkbcommon0 libxrender1
rm -rf /var/lib/apt/lists/*

if [ "$VERSION" = "latest" ]; then
    VERSION=""
    for series in $(curl -fsSL "$RELEASE_URL/" | grep -o 'Blender[0-9]\+\.[0-9]\+/' | sort -u -V -r); do
        VERSION="$(curl -fsSL "$RELEASE_URL/$series" \
            | grep -o 'blender-[0-9]\+\.[0-9]\+\.[0-9]\+-linux-x64\.tar\.xz' \
            | sed 's/^blender-//; s/-linux-x64\.tar\.xz$//' | sort -u -V | tail -n 1)"
        if [ -n "$VERSION" ]; then
            break
        fi
    done
    if [ -z "$VERSION" ]; then
        echo "ERROR: Could not find the latest Blender release for Linux x86_64"
        exit 1
    fi
fi

SERIES="Blender${VERSION%.*}"
TARBALL="blender-${VERSION}-linux-x64.tar.xz"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

curl -fsSL -o "$TMP_DIR/$TARBALL" "$RELEASE_URL/$SERIES/$TARBALL"
curl -fsSL -o "$TMP_DIR/SHA256SUMS" "$RELEASE_URL/$SERIES/blender-${VERSION}.sha256"
expected="$(awk -v tarball="$TARBALL" '$2 == tarball { print $1 }' "$TMP_DIR/SHA256SUMS")"
if [ -z "$expected" ]; then
    echo "ERROR: $TARBALL is not listed in blender-${VERSION}.sha256"
    exit 1
fi
(cd "$TMP_DIR" && printf '%s  %s\n' "$expected" "$TARBALL" | sha256sum -c -)

rm -rf "$INSTALL_DIR"
mkdir -p "$INSTALL_DIR"
tar -xJf "$TMP_DIR/$TARBALL" -C "$INSTALL_DIR" --strip-components=1
ln -sf "$INSTALL_DIR/blender" /usr/local/bin/blender

echo "Blender $VERSION installed successfully!"
