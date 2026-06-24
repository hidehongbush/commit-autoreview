<img width="1774" height="887" alt="ChatGPT Image 2026년 6월 24일 오후 10_47_41" src="https://github.com/user-attachments/assets/0c3cc290-2ce4-4dfa-af64-15a6dd9c48d0" />
# git-ai-review

Local git hooks that use your own `claude` and `codex` CLIs to:

1. **Auto-write commit messages** when you commit without `-m` (Claude).
2. **Review every commit** right after it lands, from two engines (Claude + Codex).

Everything runs locally, in the repo you committed in, using each person's own
AI subscription. No server, no per-seat SaaS, no API keys to manage.

## Requirements

Each user needs these installed and logged in:

- [`claude`](https://docs.claude.com/en/docs/claude-code) (Claude Code CLI)
- [`codex`](https://developers.openai.com/codex/cli) (Codex CLI)

If one is missing, that part is skipped silently (the commit still succeeds).

## Install

Clone, then run the installer for your shell:

```bash
# macOS / Linux / Git Bash
git clone <this-repo-url> git-ai-review
cd git-ai-review
sh install.sh
```

```powershell
# Windows PowerShell
git clone <this-repo-url> git-ai-review
cd git-ai-review
./install.ps1
```

This sets a global `core.hooksPath`, so **every git repo on the machine** is
covered, including ones you clone later. Each repo's review runs in that repo's
own folder context.

## Usage

```bash
git add <files>
git commit --no-edit     # Claude writes the message, then both engines review
```

- `git commit` (no `-m`) opens your editor pre-filled with the AI message, so you
  can edit before saving. Set a sane editor once: `git config --global core.editor "code --wait"`.
- `git commit -m "your message"` keeps your message; only the review runs.

## Control

One-off skips (set the env var for a single commit):

| Goal | macOS / Linux / Git Bash | PowerShell |
| --- | --- | --- |
| Skip everything this commit | `NO_AI=1 git commit ...` | `$env:NO_AI=1; git commit ...; ri Env:NO_AI` |
| Skip the review only | `SKIP_AI_REVIEW=1 git commit ...` | `$env:SKIP_AI_REVIEW=1; git commit ...; ri Env:SKIP_AI_REVIEW` |
| Skip message generation only | `SKIP_AI_MSG=1 git commit` | `$env:SKIP_AI_MSG=1; git commit; ri Env:SKIP_AI_MSG` |

Passing your own `-m "message"` already skips message generation (the review still runs).

Persistent switches:

| Goal | Command |
| --- | --- |
| Opt one repo out | `git config core.hooksPath .git/hooks` (run inside that repo) |
| Turn it off everywhere | `git config --global --unset core.hooksPath` |
| Change behavior | edit the files in `~/.git-hooks/` (re-run install to push updates) |

## Notes

- Reviews print to the terminal where you commit. The commit blocks until the
  review finishes (roughly 20-50s for both engines).
- Each commit spends a bit of each user's own Claude/Codex usage. For chatty
  commit habits, consider moving the review to a `pre-push` hook instead.
- Hooks are POSIX `sh`, so they work on macOS, Linux, and Git Bash on Windows.
