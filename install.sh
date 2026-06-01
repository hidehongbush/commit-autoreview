#!/bin/sh
# Install the AI commit hooks globally for the current user.
# After this, EVERY git repo on this machine will:
#   1. auto-generate a commit message (Claude) when you commit without -m
#   2. run a dual code review (Claude + Codex) after each commit
set -e

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
DEST="$HOME/.git-hooks"

mkdir -p "$DEST"
cp "$SCRIPT_DIR/hooks/prepare-commit-msg" "$DEST/prepare-commit-msg"
cp "$SCRIPT_DIR/hooks/post-commit" "$DEST/post-commit"
chmod +x "$DEST/prepare-commit-msg" "$DEST/post-commit"

# git on Windows (git-bash) wants a mixed path like C:/Users/...; cygpath provides it.
HOOKS_PATH="$DEST"
if command -v cygpath >/dev/null 2>&1; then
  HOOKS_PATH=$(cygpath -m "$DEST")
fi
git config --global core.hooksPath "$HOOKS_PATH"

echo "Installed AI commit hooks at: $HOOKS_PATH"
echo "Every git repo on this machine is now covered."
echo
echo "Requirements (per user): 'claude' and 'codex' CLIs installed and logged in."
echo "If one is missing, that part is skipped silently."
echo
echo "Opt a single repo out:  git config core.hooksPath .git/hooks"
echo "Uninstall everywhere:   git config --global --unset core.hooksPath"
