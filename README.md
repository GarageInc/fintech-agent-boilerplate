# Fintech Agent Boilerplate

Agent-ready starter for **web / blockchain / financial** apps under active agent development.

Portable **rules, settings, skills, hooks, and CI** distilled from battle-tested trading/fintech practice, plus curated open design/React skills. Not a product clone.

## Quick start

```bash
npx degit GarageInc/fintech-agent-boilerplate my-app
cd my-app
# or: git clone https://github.com/GarageInc/fintech-agent-boilerplate.git my-app

./scripts/sync-agent-surfaces.sh   # keep Claude / Cursor / Codex skill trees aligned
./scripts/secret-scan.sh
```

Open in Cursor or Claude Code — `AGENTS.md` + `CLAUDE.md` load automatically. Then scaffold Next.js / Vite / Expo / Foundry into the same folder.

## What’s included

| Path | Purpose |
| --- | --- |
| `AGENTS.md` | Lean always-on contract (commands, invariants, DoD, skills) |
| `CLAUDE.md` | Working style + workflow |
| `docs/engineering-guidelines.md` | Long-form design guide (on demand) |
| `.claude/rules/` + `.cursor/rules/` | Path-scoped: money, wallets, orders, realtime, ledger, observability, testing, stack |
| `.claude/skills/` (+ mirrored) | roast, research, test, implement, ship-check, pr-review, multi-agent, security, web3, design |
| `.claude/hooks/` | Block secret writes + dangerous Bash (pipe-to-shell, force-push, push to main) |
| `.github/workflows/pr-gates.yml` | CI: secret-scan + unsafe-pattern-scan + rust-check (skips if no Cargo.toml) |
| `templates/rust-skeleton/` | Suggested Rust workspace layout |
| `.github/CODEOWNERS` + PR template | Human review for control plane; checklist PRs |
| `.githooks/pre-push` | Optional local pre-push gate |
| `docs/backlog.md` | Unfinished work only |
| `docs/safe-shipping.md` | Branch protection + agent PR path |
| `templates/app-skeleton/` | Suggested `src/` layout |

## Skills

| Skill | Use when |
| --- | --- |
| `roasting` | Stress-test a plan or architecture |
| `research` | Multi-source investigation |
| `testing` | Test-first / fixtures |
| `implement` | Build / fix with DoD |
| `commit` | Atomic Conventional Commits (no AI footers) |
| `rust` | Rust crates: money types, unsafe, cargo fmt/clippy/test |
| `ship-check` | Pre-merge “are we done?” |
| `unsafe-code-scan` | Malware / unsafe patterns / supply chain |
| `safe-pr` | Scans + review before opening a PR |
| `pr-review` | Review a PR/diff |
| `multi-agent` | Parallel explore + single-writer implement |
| `security-review` | Wallets, secrets, money paths |
| `blockchain-finance` | Chain / DeFi / trading domain |
| `frontend-design` | Distinctive UI (Apache-2.0) |
| `vercel-react-best-practices` | React/Next performance (MIT) |
| `web-design-guidelines` | UI/a11y audit |

After editing skills under `.claude/skills/`, run `./scripts/sync-agent-surfaces.sh`.

## Doc discipline (Pit-style)

When behavior changes, update the owning `README.md` and `docs/` **in the same task**. Unfinished work → `docs/backlog.md`. Completed work → commits/PRs — no central progress log.

## Commits & PRs

Conventional Commits, one concern per PR (~200–400 lines), Why/What/Verification/Risk/Docs template, squash-merge for single-concern PRs — see `docs/commits-and-prs.md`. Use skills `commit` and `safe-pr`.

## Safety

- No private keys, mnemonics, or production credentials in this repo.
- Hooks block secret file writes and dangerous Bash (remote pipe-to-shell, `--no-verify`, force-push, direct push to `main`).
- CI `pr-gates`: `secret-scan` + `unsafe-pattern-scan` + conditional `rust-check`.
- Agents open PRs via `safe-pr` after `ship-check` + `unsafe-code-scan` + `pr-review`.
- Enable GitHub branch protection (see `docs/safe-shipping.md`) — rules alone cannot stop a human merge bypass.
- Community skills keep their licenses.

## Stack suggestions (not locked)

Ask before adding deps. Common fit:

- **Web:** TypeScript strict, Next/Vite, TanStack Query, Zod, decimal money, viem/Solana behind adapters, Vitest/Playwright
- **Rust:** stable toolchain + clippy/rustfmt, `rust_decimal` / fixed-point, adapters for chain SDKs, `./scripts/rust-check.sh`

## Design notes

See [docs/review-and-enhancements.md](docs/review-and-enhancements.md) for the agent-team hardening review.

## License

MIT for original content. Bundled community skills keep their own licenses.
