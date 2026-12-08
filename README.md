# Fintech Agent Boilerplate

Agent-ready starter for **web / blockchain / financial** apps.

This is not a product clone. It is a portable environment of **rules, settings, and skills** distilled from battle-tested trading and fintech engineering practice, plus curated open skills for design and React performance.

Use it as the first commit of a new app, or copy `.claude/`, `.cursor/`, `AGENTS.md`, and `CLAUDE.md` into an existing repo.

## What’s included

| Path | Purpose |
| --- | --- |
| `AGENTS.md` | Always-on engineering contract for any coding agent |
| `CLAUDE.md` | Claude / Cursor entrypoint + working style |
| `.claude/rules/` | Scoped rules: money math, wallets/security, realtime, orders, testing, stack |
| `.cursor/rules/` | Same rules as Cursor `.mdc` files |
| `.claude/skills/` + `.cursor/skills/` | Workflow skills (roast, research, test, implement, security, web3) + curated design/React skills |
| `templates/app-skeleton/` | Suggested `src/` layout for Next.js / React apps |
| `docs/` | How to adopt, extend, and keep the environment safe |
| `.env.example` | Placeholder-only env template (no secrets) |
| `scripts/secret-scan.sh` | Quick scan before publishing |

## Quick start

```bash
# New repo from this boilerplate
npx degit GarageInc/fintech-agent-boilerplate my-app
cd my-app

# Or clone
git clone https://github.com/GarageInc/fintech-agent-boilerplate.git my-app
cd my-app

# Open in Cursor / Claude Code — AGENTS.md loads automatically
```

Then scaffold your app (Next.js, Vite, Expo, Foundry, etc.) under this folder, or keep only the agent files.

**Doc discipline (Pit-style):** when behavior changes, agents must update the owning `README.md` and `docs/` in the same task. Unfinished work goes in a backlog; completed work lives in commits/PRs — not a central progress log.

## Skills (invoke by name or when triggered)

| Skill | Use when |
| --- | --- |
| `roasting` | Stress-test a plan, PR, or architecture until weak assumptions die |
| `research` | Multi-source investigation into markets, protocols, competitors, or tech choices |
| `testing` | Turn a bug/feature into a failing check, then prove the fix |
| `implement` | Surgical implementation loop with clear done criteria |
| `security-review` | Wallet, signing, secrets, auth, and money-path review |
| `blockchain-finance` | Web3 / DeFi / trading domain patterns |
| `frontend-design` | Distinctive UI (Apache-2.0, Anthropic) |
| `vercel-react-best-practices` | React/Next performance (MIT, Vercel) |
| `web-design-guidelines` | UI/a11y guideline audit (Vercel) |

## Safety

- **No private keys, mnemonics, API tokens, or production credentials** ship in this repo.
- Run `./scripts/secret-scan.sh` before every public push.
- Keep real secrets in a password manager / CI secrets — never in git.
- Third-party skills retain their original licenses (`LICENSE.txt` where present).

## Stack suggestions (not locked)

Agents should ask before adding dependencies. Common fit for this domain:

- **Web:** TypeScript strict, Next.js or Vite, TanStack Query, Zod at boundaries
- **Money:** decimal library (`decimal.js` / `big.js` / fixed-point), never raw `number` for balances
- **Chain:** viem / ethers / `@solana/kit` behind adapters; wallets sign, apps don’t hold keys
- **Realtime:** one WS connection per venue; vanilla stores for ticks; React only for UI
- **Tests:** Vitest / Playwright; fixtures for chain/API payloads

See `AGENTS.md` and `.claude/rules/` for the full contract.

## License

MIT for original boilerplate content. Bundled community skills keep their own licenses.
