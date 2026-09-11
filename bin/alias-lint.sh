#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
alias_file="${root_dir}/.bash_aliases"
meta_file="${root_dir}/aliases.json"

fail() {
  printf 'alias-lint: %s\n' "$1" >&2
  exit 1
}

[ -f "$alias_file" ] || fail "missing .bash_aliases"
[ -f "$meta_file" ] || fail "missing aliases.json"

# The alias file is sourced, so its first line is a shellcheck directive.
first_line="$(sed -n '1p' "$alias_file")"
case "$first_line" in
  '# shellcheck shell=bash'|'#!/usr/bin/env bash') ;;
  *) fail "alias file needs a bash shellcheck line" ;;
esac

# Parse metadata with the Python standard library only.
python3 - "$meta_file" <<'PY'
import json
import sys

path = sys.argv[1]
with open(path, 'r', encoding='utf-8') as handle:
    data = json.load(handle)
required = {'name', 'entry', 'shell', 'revision', 'groups', 'checks'}
missing = required.difference(data)
if missing:
    raise SystemExit('missing metadata keys: ' + ', '.join(sorted(missing)))
if data['entry'] != '.bash_aliases':
    raise SystemExit('entry must be .bash_aliases')
if data['shell'] != 'bash':
    raise SystemExit('shell must be bash')
if not isinstance(data['groups'], dict) or not data['groups']:
    raise SystemExit('groups must be a non-empty object')
PY

# Every alias name in metadata must appear in the sourced file.
python3 - "$meta_file" "$alias_file" <<'PY'
import json
import re
import sys

meta_path, alias_path = sys.argv[1], sys.argv[2]
with open(meta_path, 'r', encoding='utf-8') as handle:
    groups = json.load(handle)['groups']
with open(alias_path, 'r', encoding='utf-8') as handle:
    text = handle.read()
names = sorted({name for values in groups.values() for name in values})
missing = [name for name in names if not re.search(r'alias\s+' + re.escape(name) + r'=', text)]
if missing:
    raise SystemExit('aliases missing from file: ' + ', '.join(missing))
PY

# Source in a subshell so the lint process is not changed.
bash -c 'set -euo pipefail; source "$1"; alias -p >/dev/null' _ "$alias_file"

printf 'alias-lint: ok\n'
