#!/bin/sh
# uninstall.sh — remove global commit-msg hook and unset core.hooksPath

set -e

HOOK_DIR="${HOME}/.git-hooks"

if [ -f "${HOOK_DIR}/commit-msg" ]; then
    rm "${HOOK_DIR}/commit-msg"
    echo "Removed ${HOOK_DIR}/commit-msg"
else
    echo "No commit-msg hook found at ${HOOK_DIR}/commit-msg"
fi

# Restore backup if one exists
if [ -f "${HOOK_DIR}/commit-msg.bak" ]; then
    echo "Backup found at ${HOOK_DIR}/commit-msg.bak (not restored automatically)"
fi

# Only unset hooksPath if no other hooks remain in the directory
if [ -d "$HOOK_DIR" ]; then
    remaining=$(find "$HOOK_DIR" -maxdepth 1 -type f ! -name '*.bak' 2>/dev/null | wc -l)
    if [ "$remaining" -eq 0 ]; then
        git config --global --unset core.hooksPath 2>/dev/null || true
        echo "Unset global core.hooksPath"
    else
        echo "Other hooks still present in ${HOOK_DIR} — keeping core.hooksPath"
    fi
fi
