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

## Design workflow

Tools: Penpot MCP (`penpot`) for reading/editing designs, Playwright MCP (`playwright`) for rendering and screenshots. **Load the `penpot-design` skill before any UI design or design→code work, and fill its verification table with real numbers at the start and at the end of every design task — the rules are re-checked each time, not read once.**

- Follow the existing design or reference if there is one (Penpot file, mockup, or the current UI). Do not invent a new visual language when a reference exists.
- One accent color. Spacing on an 8px scale. Maximum two fonts.
- Check contrast (WCAG AA: 4.5:1 for body text, 3:1 for large text and UI edges) and check both mobile (~390px) and desktop (~1440px) widths.
- After UI changes, screenshot the page with Playwright, critique the screenshot, and fix the problems before saying you're done.
- Penpot MCP only reaches a file when its browser tab has **MCP → Connect** active; ask, don't guess, if no session is listed.
