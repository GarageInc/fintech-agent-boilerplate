---
paths:
  - "**/*.{ts,tsx,js,jsx,mjs,cjs,py,sh,bash,zsh}"
  - "**/package.json"
  - "**/Dockerfile*"
  - "**/.github/workflows/**"
---

# Safe code (anti-malware / anti-footgun)

Agents must not introduce or merge patterns that exfiltrate secrets, run remote payloads, or weaken trust boundaries.

## Never ship (block / rewrite)

- Remote code execution: `curl … | bash`, `wget … | sh`, `fetch(…).then(eval)`, piping untrusted content into a shell
- Obfuscated payloads: long `eval`/`Function(`/`atob`/`fromCharCode` chains, unexpected base64 blobs executed as code
- Unexpected binaries: committed `.exe` / `.dll` / miners / packed blobs without an explicit audited reason
- Hidden network beacons in app code unrelated to the product (hardcoded IPs posting env/process env)
- Dependency install scripts that download and run unsigned third-party installers
- Weakening TLS / certificate checks “just for tests” in production paths (`NODE_TLS_REJECT_UNAUTHORIZED=0` in app runtime)
- Disabling auth, CSRF, or signature verification behind a “temporary” flag left on

## Supply chain

- Prefer lockfiles; do not delete them to “make install work.”
- New dependencies require asking the user: name, why, what it replaces, install-script risk.
- Pin actions in GitHub workflows to full commit SHAs when practical; never use mutable tags for high-trust steps without review.
- Do not add postinstall scripts that fetch remote code.

## Agent / hook config is production code

Changes to `.claude/settings.json`, `.claude/hooks/**`, `.cursor/hooks*`, `.mcp.json`, workflow gates, or `CODEOWNERS` need explicit human review — treat like a Dockerfile.

## When reviewing a diff

Flag anything that: reads env/files and sends them outbound; shells out with user-controlled strings; writes to `~/.ssh` or browser profiles; disables security headers; opens a catch-all proxy; or adds admin routes without auth.
