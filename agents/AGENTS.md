# Agent instructions (opencode / Codex / any coding agent)

## Token budget (always)

Every turn re-sends this file + chat history. Treat tokens as a budget:
- Do **not** read all of `~/openspec/MEMORY.md`. At session start, read at most the newest **2–3** entries (`sed -n '1,40p'`). Older notes live in `~/openspec/MEMORY-ARCHIVE.md` — open only if the user asks or a specific past decision is required.
- After a session that changed anything worth remembering, **prepend** a short entry to MEMORY.md (newest on top, `## YYYY-MM-DD — topic`, 5–15 lines). Keep MEMORY itself small; if it grows past ~30 entries, move older ones to MEMORY-ARCHIVE.md.
- Prefer `rg`/`sed`/diffs over full-file reads. Cap shell output (~150 lines). Never re-read what you already saw. Stop exploring when evidence is enough.
- Load the `token-frugal` skill for any multi-step repo analysis or exploration.

Big planned work still goes through openspec changes (`~/openspec/changes/`). MEMORY is an index of outcomes, not the plan.

## Dotfiles

Managed with GNU Stow (`~/dotfiles`, one dir per package, `stow -t ~ <packages>`). After changing stowed files run `setup-health`. Never commit secrets. This file is stowed from `dotfiles/agents/`.

## Project rules

Project rules live in skills / `.cursor/rules`, not here — load `ozimizedu-review` before touching `math-api` or `math-web` (MA-196).
