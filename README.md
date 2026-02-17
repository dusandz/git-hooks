# git-hooks

Global git hooks for commit message normalization.

## What it does

The `commit-msg` hook automatically cleans up commit messages:

1. **Strips AI attribution** — removes `Co-Authored-By` lines referencing Claude, ChatGPT, Anthropic, Copilot, and similar AI tools.
2. **Capitalizes subject line** — ensures the first letter after any `[PREFIX]` tag is uppercase.
3. **Removes trailing period** — strips a trailing `.` from the subject line.
4. **Trims whitespace** — removes trailing whitespace from all lines.
5. **sgco prefix warning** — for repos under an `sgco/` path, warns if the subject line is missing a `[TICKET-XXX]` or `[Quick]` prefix.

## Install

```sh
git clone https://github.com/dusandz/git-hooks.git
cd git-hooks
./scripts/install.sh
```

This copies the hook to `~/.git-hooks/` and sets `core.hooksPath` globally. Existing hooks in that directory are preserved; an existing `commit-msg` hook is backed up to `commit-msg.bak`.

## Uninstall

```sh
./scripts/uninstall.sh
```

Removes the `commit-msg` hook from `~/.git-hooks/` and unsets `core.hooksPath` if no other hooks remain.
