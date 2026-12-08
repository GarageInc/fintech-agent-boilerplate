# Skills catalog

Project skills live in `.claude/skills/` and `.cursor/skills/` (mirrored).

## First-party (MIT, this boilerplate)

| Skill | Trigger ideas |
| --- | --- |
| `roasting` | roast, grill, stress-test, red-team a plan |
| `research` | research, compare, survey, deep-dive |
| `testing` | TDD, failing test, regression, fixtures |
| `implement` | implement, build, ship, fix |
| `security-review` | security review, threat model, audit wallets |
| `blockchain-finance` | DeFi, trading UI, swaps, custody, chain adapters |

## Bundled community skills

| Skill | License | Origin |
| --- | --- | --- |
| `frontend-design` | Apache-2.0 | Anthropic skill pack |
| `vercel-react-best-practices` | MIT | Vercel |
| `web-design-guidelines` | (see skill metadata) | Vercel |

## Recommended installs (not vendored)

Install into your user or project skills when needed — do not commit API keys:

- Wallet / chain: Reown AppKit, viem docs, Solana kit docs
- Analytics / on-chain: Dune, Sim (as separate skills from their vendors)
- Review loops: your team’s PR review skill if you have one

Use `npx skills` / vendor docs rather than copying unlicensed material into a public repo.
