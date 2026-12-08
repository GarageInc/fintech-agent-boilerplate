---
name: ship-check
description: Pre-merge done gate — runs project checks, secret scan, fintech invariant review, and docs/backlog completeness. Use when the user asks if work is merge-ready, to ship-check, pre-merge, or verify definition of done.
---

# Ship-check

Run before claiming a change is merge-ready.

## Steps

1. Restate success criteria from the task.
2. Run project checks that exist (typecheck, test, build, lint if the project requires it).
3. Run `./scripts/secret-scan.sh` when present.
4. Diff review against fintech invariants in `AGENTS.md` (money, retries, keys, WS, ledger, PII).
5. Confirm owning `README.md` / `docs/` updated if behavior changed; backlog updated if unfinished.
6. Confirm PR/commit message would explain why, not only what.

## Output

```markdown
## Ship-check
- Criteria:
- Commands run:
- Invariants:
- Docs:
- Verdict: READY | NOT READY
- Blockers:
```

Do not say READY if checks were skipped without stating why.
