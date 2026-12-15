#!/bin/bash
# References:
#   - https://antigravity.google/docs/install?tab=cli
#   - https://antigravity.google/cli/install.sh

set -eu

echo "Activating feature 'antigravity-cli'"

INSTALLER_URL="https://antigravity.google/cli/install.sh"

_install_antigravity_cli() {
    _user="${_REMOTE_USER:-root}"
    _user_home="${_REMOTE_USER_HOME:-$(getent passwd "$_user" | cut -d: -f6)}"

    # Download to a file first so that a failed download fails the build instead of running an empty script.
    _tmp_dir="$(mktemp -d)"
    trap 'rm -rf "$_tmp_dir"' EXIT
    chmod 755 "$_tmp_dir"
    if command -v curl >/dev/null; then
        curl -fsSL -o "$_tmp_dir/install.sh" "$INSTALLER_URL"
    elif command -v wget >/dev/null; then
        wget -qO "$_tmp_dir/install.sh" "$INSTALLER_URL"
    else
        echo "ERROR: curl or wget is required but neither was found!"
        return 1
    fi
    chmod 644 "$_tmp_dir/install.sh"

    # Install as the remote user, so that agy can update itself in its home directory.
    if [ "$(id -u)" = "0" ] && [ "$_user" != "root" ]; then
        su - "$_user" -c "bash '$_tmp_dir/install.sh'"
    else
        bash "$_tmp_dir/install.sh"
    fi

    # ~/.local/bin is not on PATH for every user and shell, so link agy from /usr/local/bin.
    ln -sf "$_user_home/.local/bin/agy" /usr/local/bin/agy
}

_install_antigravity_cli

echo "Antigravity CLI installed successfully!"
