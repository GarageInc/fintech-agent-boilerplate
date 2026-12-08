## Summary

-

## Risk

- [ ] Touches money / signing / custody
- [ ] Touches secrets, hooks, agent settings, or CI gates
- [ ] Adds or upgrades dependencies

## Verification

- [ ] Project checks run (typecheck/test/build as applicable)
- [ ] `./scripts/secret-scan.sh`
- [ ] `./scripts/unsafe-pattern-scan.sh`
- [ ] `pr-review` / `unsafe-code-scan` completed (note findings)

## Docs

- [ ] Owning README/docs updated (or N/A — no behavior change)
- [ ] Backlog updated for unfinished work

## Notes for reviewers

-
