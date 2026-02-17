#!/bin/sh
# install.sh — install global commit-msg hook
#
# Sets up ~/.git-hooks/ as the global hooks directory and copies the
# commit-msg hook into it. Preserves any existing hooks already there.

set -e

HOOK_DIR="${HOME}/.git-hooks"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HOOK_SRC="${SCRIPT_DIR}/commit-msg"

if [ ! -f "$HOOK_SRC" ]; then
    echo "Error: commit-msg hook not found at ${HOOK_SRC}" >&2
    exit 1
fi

# Create hooks directory if needed
mkdir -p "$HOOK_DIR"

# Copy the hook, warning if one already exists
if [ -f "${HOOK_DIR}/commit-msg" ]; then
    echo "Existing commit-msg hook found at ${HOOK_DIR}/commit-msg"
    echo "Backing up to ${HOOK_DIR}/commit-msg.bak"
    cp "${HOOK_DIR}/commit-msg" "${HOOK_DIR}/commit-msg.bak"
fi

cp "$HOOK_SRC" "${HOOK_DIR}/commit-msg"
chmod +x "${HOOK_DIR}/commit-msg"

# Set global hooks path
git config --global core.hooksPath "$HOOK_DIR"

echo "Installed commit-msg hook to ${HOOK_DIR}/commit-msg"
echo "Global core.hooksPath set to ${HOOK_DIR}"
