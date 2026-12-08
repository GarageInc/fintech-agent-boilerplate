# Adopting this boilerplate

## New app

1. Clone or `degit` this repo as your project root.
2. Scaffold your framework (`create-next-app`, Vite, Expo, Foundry, etc.) into the same folder, keeping agent files.
3. Fill `.env` from `.env.example` — never commit real values.
4. Customize the “Project-specific instructions” block in `AGENTS.md`.
5. Keep a real owning `README.md` / `docs/` surface — agents are required to update them when behavior changes (Pit-style).
6. Delete `templates/` once you’ve copied what you need, or keep it as reference.

## Existing app

Copy into the repo root:

- `AGENTS.md`, `CLAUDE.md`
- `.claude/` and `.cursor/`
- optionally `scripts/secret-scan.sh` and docs

Merge carefully if you already have agent files.

## Keeping it safe

- Run `./scripts/secret-scan.sh` before making the repo public or pushing.
- Do not vendor real product configs, RPC keys, or wallet fixtures with funds.
- When adding community skills, keep their `LICENSE` files.
