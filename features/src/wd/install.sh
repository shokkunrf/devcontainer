#!/bin/sh
set -eu

echo "Activating feature 'wd'"

VERSION="${VERSION:-latest}"

fail() {
    echo "ERROR: $*" >&2
    exit 1
}

require_v2() {
    _major="${1#v}"
    _major="${_major%%.*}"
    case "$_major" in
        '' | *[!0-9]*) fail "Cannot read a wd version from '$1'." ;;
    esac
    [ "$_major" -ge 2 ] || fail "This feature installs wd v2 or later, but the version is '$1'. Use feature version 1 (':1') for wd v1."
}

case "$VERSION" in
    latest) ;;
    v*[!0-9A-Za-z.-]* | [!v]*) fail "Invalid version: '$VERSION'. Expected 'latest' or a wd Release tag such as 'v2.0.0'." ;;
    *) require_v2 "$VERSION" ;;
esac

if [ "$VERSION" = "latest" ]; then
    _url="https://github.com/shokkunrf/wd/releases/latest/download/install.sh"
else
    _url="https://github.com/shokkunrf/wd/releases/download/$VERSION/install.sh"
fi

_tmp="$(mktemp)"
trap 'rm -f "$_tmp"' EXIT

if command -v curl >/dev/null 2>&1; then
    curl -fsSL -o "$_tmp" "$_url" || fail "Cannot download $_url."
elif command -v wget >/dev/null 2>&1; then
    wget -qO "$_tmp" "$_url" || fail "Cannot download $_url."
else
    fail "curl or wget is required but not found."
fi

if [ "$VERSION" = "latest" ]; then
    require_v2 "$(sed -n 's/^VERSION="\(.*\)"$/\1/p' "$_tmp" | head -n 1)"
fi

sh "$_tmp" --container
