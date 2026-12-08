#!/usr/bin/env bash
# Static heuristics for malicious / unsafe patterns in source (not a full antivirus).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "== Unsafe pattern scan in $ROOT =="

python3 <<'PY'
from pathlib import Path
import re
import sys

root = Path('.').resolve()
skip_parts = {
    '.git', 'node_modules', '.bun', 'dist', '.next',
    'docs', '.claude', '.cursor', '.agents',
}
skip_names = {
    'unsafe-pattern-scan.sh', 'block-dangerous-bash.sh',
    'AGENTS.md', 'CLAUDE.md', 'README.md',
}

patterns = [
    (r'curl[^|\n]*\|\s*(ba)?sh', 'curl-pipe-shell'),
    (r'wget[^|\n]*\|\s*(ba)?sh', 'wget-pipe-shell'),
    (r'NODE_TLS_REJECT_UNAUTHORIZED\s*=\s*0', 'tls-disabled'),
    (r'child_process\.exec\([^)]*\$\{|execSync\([^)]*\$\{', 'shell-interpolation'),
    (r'new Function\s*\(|\beval\s*\(', 'eval-function'),
    (r'dangerouslySetInnerHTML\s*:\s*\{\s*__html:\s*[^}]+\+', 'xss-html-concat'),
    (r'"postinstall"\s*:\s*"[^"]*(curl|wget|https?://)', 'postinstall-remote'),
]

fail = False
files = []
for path in root.rglob('*'):
    if not path.is_file():
        continue
    if any(p in skip_parts for p in path.parts):
        continue
    if path.name in skip_names:
        continue
    if path.suffix.lower() in {'.png', '.jpg', '.jpeg', '.webp', '.gif', '.woff', '.woff2', '.ico'}:
        continue
    files.append(path)

for pat, label in patterns:
    rx = re.compile(pat)
    hits = []
    for path in files:
        try:
            text = path.read_text(encoding='utf-8', errors='ignore')
        except OSError:
            continue
        for i, line in enumerate(text.splitlines(), 1):
            if rx.search(line):
                hits.append(f'{path}:{i}:{line.strip()[:200]}')
    if hits:
        fail = True
        print(f'MATCH ({label}):')
        print('\n'.join(hits))

if fail:
    print('FAIL: unsafe patterns detected — review before merge')
    sys.exit(1)
print('OK: no high-signal unsafe patterns found')
sys.exit(0)
PY
