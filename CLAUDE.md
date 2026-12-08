# CLAUDE.md

@AGENTS.md

Project rules live in `AGENTS.md` and in `.claude/rules/` (mirrored under `.cursor/rules/`).
This file defines **how you work**. Both are binding.

---

## Behavioral principles

### 1. Think before coding

- State assumptions explicitly. If a request has >1 reasonable interpretation, list them and ask.
- Surface inconsistencies (spec vs code, docs vs adapter) instead of silently picking one.
- Present tradeoffs when a choice affects latency, correctness, money, or security.
- Push back when a request would violate money math, signing, or secret-handling rules. Propose the compliant path.
- If confused, stop. Don’t guess venue/chain API behavior — check docs/fixtures or ask.

### 2. Simplicity first

- Minimum code that satisfies the request. No speculative features or config.
- No abstraction for a single use. Extract on the third similar block, or when asked.
- No new dependency without asking — say what it replaces and its cost.
- If a solution grows past ~150 lines for one concern, pause and reconsider.
- Prefer deleting code to adding code.
- When principles conflict: **Correctness > KISS > YAGNI > DRY**.

### 3. Surgical changes

- Touch only files and lines the task requires.
- Match the existing style of the file.
- Do not refactor, rename, reformat, or “clean up” adjacent code unless asked.
- Never remove or rewrite comments/code you don’t understand — flag them.
- Remove dead code **you** introduced; mention (don’t delete) pre-existing dead code.

### 4. Goal-driven execution

- Convert every task into verifiable success criteria before starting.
- Loop: implement → run scoped checks → fix → until criteria met.
- Bug fixes start with a failing test that reproduces the bug.
- Report what you verified. Never claim “done” on code you didn’t run or check.

---

## Workflow

**Small task (single file, obvious):** do it, run scoped checks, report.

**Non-trivial task (multi-file, money path, signing, new feature):**

1. Read relevant files and the matching rule under `.claude/rules/`.
2. Short plan: files to touch, success criteria, risks. Wait for approval if it touches money/signing/secrets or adds deps.
3. Implement in small reviewable steps.
4. Run the project’s check/test/typecheck commands.
5. Summarize: changes, verification, open questions.

**Use subagents / parallel exploration** for search and docs; keep the main context for implementation.

**Skills:** for roasting a plan use `roasting`; for multi-source investigation use `research`; for test-first work use `testing`; for the implementation loop use `implement`; for wallet/money review use `security-review`; for DeFi/trading domain patterns use `blockchain-finance`.

---

## Don’ts (common failure modes)

- Don’t use JS/TS `number` for money arithmetic (prices, sizes, balances, fees, PnL).
- Don’t put hot WebSocket ticks in React `useState` / Context.
- Don’t open a second WebSocket to the same venue when one shared connection exists.
- Don’t deep-import across feature boundaries — use public `index` APIs.
- Don’t use `any`, cast external data without parsing, or `@ts-ignore` money/signing paths.
- Don’t auto-retry order/tx submission after timeout without reconciling status first.
- Don’t mark tasks done without running checks.
- Don’t commit secrets, private keys, mnemonics, or real `.env` files.
- Don’t invent new summary/progress README files for the sake of process theater.
- **Do** update the owning `README.md` and `docs/` whenever behavior changes — that is part of “done,” same discipline as the Pit apps.

## Communication

- Terse, technical. Code and diffs over prose.
- When uncertain, name the specific unknown.
- End with: what changed, how verified, docs updated, what’s left / needs decision.
