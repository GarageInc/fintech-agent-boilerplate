# AGENTS.md

Source of truth for coding agents (Claude Code, Cursor, Codex, Copilot). `CLAUDE.md` imports this file.
If a rule conflicts with an in-session user instruction, ask before breaking it.

**Domain:** web, blockchain, and financial apps. Correctness of money and signing beats cleverness.

Long-form design guidance: [docs/engineering-guidelines.md](docs/engineering-guidelines.md) (read on demand — not every session).

---

## Project-specific instructions

Customize this block per app:

- Check the worktree before editing. Preserve unrelated changes.
- Run checks from the project that owns the change.
- **Update affected reference docs when behavior changes** — owning `README.md`, `docs/`, and any area guide. Part of the task, not a follow-up.
- Record unfinished work in [docs/backlog.md](docs/backlog.md) (or the app’s backlog). Completed work lives in commits/PRs — no central progress log.
- Prefer PRs into `main`/`master`. Never force-push shared branches without an explicit ask.
- Never add `Co-Authored-By` or “Generated with …” footers unless the user asks.
- Keep secrets out of source, logs, docs, fixtures, and telemetry.
- Report what changed, what was checked, docs touched, and remaining blockers.

### Working rules

- **Ask when unclear.** Multiple readings → list them. Confused → stop and say so.
- **Keep changes surgical.** Match style. No adjacent cleanup. Every line traces to the request.
- **Check first.** Bug → failing test → fix. Refactor → green before and after.

### Commands (fill in for your app)

```bash
# Examples — replace with real scripts after scaffolding
bun install                 # or npm / pnpm
bun run typecheck           # tsc --noEmit
bun test                    # unit tests
bun run build               # production build

# Rust (when Cargo.toml exists)
cargo fmt --all -- --check
cargo clippy --all-targets --all-features -- -D warnings
cargo test --all-features
./scripts/rust-check.sh     # fmt + clippy + test (no-ops if no Cargo.toml)

./scripts/secret-scan.sh
./scripts/unsafe-pattern-scan.sh
```

Agents: prefer the project’s documented scripts over inventing new ones.

### Layout (suggested)

- Web/TS: `templates/app-skeleton/` and `.claude/rules/web-stack.md`
- Rust: `templates/rust-skeleton/` and `.claude/rules/rust.md`
- Vendor SDKs stay behind adapters in both stacks.

---

## Critical fintech invariants

These are non-negotiable unless the user explicitly overrides after you push back:

1. **No float money** — prices, sizes, balances, fees, PnL use decimals / fixed-point / integer minor units (no JS `number` floats, no Rust `f64`). Details: `.claude/rules/money-math.md`, `.claude/rules/rust.md`.
2. **No blind money retries** — after timeout, reconcile by client id / tx hash before sending again. Details: `.claude/rules/orders-funds.md`.
3. **No keys in the client or git** — wallets sign via adapters; secrets stay server-side. Details: `.claude/rules/security-wallets.md`.
4. **Ticks out of React state** — one WS per venue; hot data in vanilla stores. Details: `.claude/rules/realtime.md`.
5. **Ledger honesty** — don’t invent balances; prefer append-only corrections; idempotent external side effects. Details: `.claude/rules/ledger-audit.md`.
6. **PII redaction** — telemetry uses opaque ids; never log signatures, seeds, or exact sensitive amounts. Details: `.claude/rules/observability.md`.
7. **No malicious / unsafe code** — no pipe-to-shell, obfuscated eval, secret exfil, shady install scripts. Details: `.claude/rules/safe-code.md`.
8. **Honest tests** — no secret fixtures, no mock-only greenwash, no skipped money/signing coverage without backlog. Details: `.claude/rules/safe-tests.md`.
9. **No unchecked PRs** — feature branch + scans + review before merge; no direct push to `main`, no `--no-verify`. Details: `.claude/rules/safe-shipping.md`.

Path-scoped copies also live under `.cursor/rules/` for Cursor. Hooks block secret file writes and dangerous Bash; CI runs `secret-scan` + `unsafe-pattern-scan`.

---

## Skills (invoke when the task matches)

| Skill | When |
| --- | --- |
| `roasting` | Stress-test a plan / architecture |
| `research` | Multi-source investigation |
| `testing` | Test-first / fixtures / regressions |
| `implement` | Build / fix with DoD |
| `commit` | Write an atomic Conventional Commit |
| `rust` | Rust crates: money types, unsafe, cargo checks |
| `ship-check` | Pre-merge / “are we done?” gate |
| `unsafe-code-scan` | Malware / unsafe-pattern / supply-chain scan |
| `safe-pr` | Branch + scans + review before opening a PR |
| `pr-review` | Review a PR or diff |
| `security-review` | Wallets, secrets, money paths |
| `blockchain-finance` | Chain / DeFi / trading domain |
| `multi-agent` | Parallel explore + implement |
| `frontend-design` | Distinctive UI |
| `vercel-react-best-practices` | React/Next performance |
| `web-design-guidelines` | UI/a11y audit |

Catalog: [docs/skills.md](docs/skills.md). Surfaces: `.claude/skills/`, `.cursor/skills/`, `.agents/skills/` (keep in sync via `./scripts/sync-agent-surfaces.sh`).

---

## Definition of done

- [ ] Stated success criteria met with evidence (commands run)
- [ ] Scoped typecheck/tests (and build when routes/config/imports changed)
- [ ] Tests added/updated for logic — especially money, orders, adapters — and are honest (`safe-tests`)
- [ ] Fintech + safety invariants above not violated
- [ ] `./scripts/secret-scan.sh` and `./scripts/unsafe-pattern-scan.sh` clean when shipping
- [ ] `./scripts/rust-check.sh` clean when `Cargo.toml` exists
- [ ] Owning `README.md` / `docs/` updated if behavior changed
- [ ] Unfinished work in backlog; no secrets introduced
- [ ] Diff limited to the task; report: changes, verification, docs, blockers

---

## Git & PRs

Full policy: `.claude/rules/commits-prs.md` and [docs/commits-and-prs.md](docs/commits-and-prs.md).

- **Commits:** Conventional Commits (`feat(scope): …`); imperative subject; body = why; one logical change. Use the `commit` skill.
- **Never** AI `Co-Authored-By`, Claude session links, or “Generated with …” in commits/PRs unless the user asks.
- **PRs:** one concern; aim ~200 lines, soft max ~400 meaningful lines (or stack/split); tests+docs with behavior.
- **Use `safe-pr`** to open/update PRs. Description: Why / What / Verification / Risk / Docs (template enforced).
- Prefer squash-merge for single-concern PRs. No direct push to `main`, no `--no-verify`, no force-push of shared branches.
- Enable branch protection + required `pr-gates` checks — `docs/safe-shipping.md`.
