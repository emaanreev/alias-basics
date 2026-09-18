#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
alias_file="${root_dir}/.bash_aliases"
lint_script="${root_dir}/bin/alias-lint.sh"

fail() {
  printf 'aliases-test: %s\n' "$1" >&2
  exit 1
}

[ -x "$lint_script" ] || fail "lint script is not executable"
[ -f "$alias_file" ] || fail "alias file is missing"

"$lint_script" >/dev/null

# Check the main groups without expanding aliases in this shell.
check_alias() {
  local name="$1"
  bash -c 'source "$1"; alias "$2" >/dev/null' _ "$alias_file" "$name"
}

for name in ls ll la l lt grep fgrep egrep rgrep gs gd gds gl gla gb gco gsw gp gf ga gc gca; do
  check_alias "$name"
done

# Confirm the guard removes the ls and grep aliases when asked.
guard_output="$(BASH_ALIASES_SAFE=1 bash -c 'source "$1"; alias ls 2>/dev/null || true; alias grep 2>/dev/null || true' _ "$alias_file")"
if [ -n "$guard_output" ]; then
  fail "safe guard left aliases behind"
fi

# Confirm the helper prints a stable summary.
summary="$(bash -c 'source "$1"; alias_show' _ "$alias_file")"
case "$summary" in
  *"ls: ll la l lt"*) ;;
  *) fail "alias_show summary is incomplete" ;;
esac

printf 'aliases-test: ok\n'
