# Backlog

Unfinished work for this repo. Agents append here when a task leaves known follow-ups.
Completed work belongs in commits/PRs — do not turn this into a progress diary.

## Open

- [ ] Fill `AGENTS.md` Commands section after scaffolding the real app
- [ ] Add project-specific stack pins to `.claude/rules/web-stack.md` if you lock a framework
- [ ] Wire CI typecheck/test once a JS package exists (`pr-gates` already runs secret + unsafe + conditional rust-check)
- [ ] Enable GitHub branch protection + required `pr-gates` checks (include `rust-check` when crates exist)
- [ ] Replace `@GarageInc` in `.github/CODEOWNERS` with real reviewers
- [ ] Optional: add `cargo deny` / `cargo audit` to `rust-check.sh` when lockfile policy is set

## Template for new items

```markdown
- [ ] <outcome> — <why it matters> — <owner area: app|docs|infra>
```
