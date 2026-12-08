---
name: safe-pr
description: Open or update a pull request only after secret scan, unsafe-pattern scan, ship-check, and a review pass. Use when creating a PR, pushing for review, or when the user asks for a safe PR / guarded merge path.
---

# Safe PR

Agents must not push unchecked work. Follow this gate before `gh pr create` / pushing a review branch.

## Gate (in order)

1. Confirm branch is **not** `main`/`master` (create a feature branch if needed).
2. Run `ship-check` (project checks + DoD + docs).
3. Run `unsafe-code-scan` (scripts + diff checklist).
4. Run `pr-review` on `$(git merge-base main HEAD)...HEAD` (or `master`).
5. If money/signing/hooks/CI changed → also `security-review`.
6. Only then: push branch + open/update PR with the template below.

If any gate is BLOCK / NOT READY / request changes → **stop** and report. Do not push “to discuss” with known Critical/High issues.

## PR body template

```markdown
## Summary
-

## Risk
- Money/signing: yes/no
- Secrets/hooks/CI: yes/no

## Verification
- Commands run:
- secret-scan:
- unsafe-pattern-scan:
- Reviews: pr-review / security-review

## Docs
- README/docs touched:
- Backlog items:
```

## Never

- `--no-verify`, force-push to shared branches, deleting gate workflows to go green
- Direct push to `main`/`master`
- Self-declaring “LGTM” without running the gates
