#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="${1:-.}"
SKILL_DIR="$ROOT_DIR/skills/refactor-governor"
SKILL_FILE="$SKILL_DIR/SKILL.md"

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

[ -d "$ROOT_DIR/.claude-plugin" ] || fail "Missing .claude-plugin directory"
[ -f "$ROOT_DIR/.claude-plugin/plugin.json" ] || fail "Missing plugin.json"
[ -f "$ROOT_DIR/README.md" ] || fail "Missing README.md"
[ -f "$ROOT_DIR/LICENSE" ] || fail "Missing LICENSE"
[ -f "$SKILL_FILE" ] || fail "Missing SKILL.md"

for path in \
  "$SKILL_DIR/references/refactor-principles.md" \
  "$SKILL_DIR/references/api-preservation-checklist.md" \
  "$SKILL_DIR/references/scaffold-alignment.md" \
  "$SKILL_DIR/references/standardization-rules.md" \
  "$SKILL_DIR/references/migration-strategy.md" \
  "$SKILL_DIR/examples/react-feature-refactor-example.md" \
  "$SKILL_DIR/examples/api-adapter-example.md" \
  "$SKILL_DIR/examples/folder-restructure-example.md"
do
  [ -f "$path" ] || fail "Missing required file: $path"
done

python3 - <<'PY' "$ROOT_DIR/.claude-plugin/plugin.json" "$SKILL_FILE" "$SKILL_DIR"
import json
import pathlib
import re
import sys

plugin_json = pathlib.Path(sys.argv[1])
skill_file = pathlib.Path(sys.argv[2])
skill_dir = pathlib.Path(sys.argv[3])
repo_root = skill_dir.parents[1]

with plugin_json.open('r', encoding='utf-8') as f:
    json.load(f)
print('plugin.json parsed successfully')

text = skill_file.read_text(encoding='utf-8')
match = re.search(r'^description:\s*(.+)$', text, re.MULTILINE)
if not match:
    raise SystemExit('SKILL.md is missing a frontmatter description')

description = match.group(1).strip()
if len(description) < 120:
    raise SystemExit('SKILL.md description is too short to express trigger intent clearly')
if len(description) > 700:
    raise SystemExit('SKILL.md description is too long and should be simplified')

local_refs = set(re.findall(r'`((?:references|examples)/[^`]+)`', text))
required_refs = {
    'references/refactor-principles.md',
    'references/api-preservation-checklist.md',
    'references/scaffold-alignment.md',
    'references/standardization-rules.md',
    'references/migration-strategy.md',
    'examples/react-feature-refactor-example.md',
    'examples/api-adapter-example.md',
    'examples/folder-restructure-example.md',
}
missing_links = sorted(required_refs - local_refs)
if missing_links:
    raise SystemExit('SKILL.md is missing required references: ' + ', '.join(missing_links))

for rel_path in required_refs:
    target = skill_dir / rel_path
    if not target.exists():
        raise SystemExit(f'Referenced file does not exist: {rel_path}')

readme = (repo_root / 'README.md').read_text(encoding='utf-8')
if 'verify-refactor-checklist.sh' not in readme:
    raise SystemExit('README.md is missing the validation script usage')

print('Skill references and README validation passed')
PY

printf '%s\n' 'Refactor governor repository checklist passed.'
