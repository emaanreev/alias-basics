# alias-basics

Small commented Bash alias set for `ls`, `grep`, and `git`. It is meant to be sourced from `~/.bashrc`, not installed as a package.

## Quick start

```sh
git clone https://github.com/emaanreev/alias-basics.git
cd alias-basics
cp .bash_aliases ~/.bash_aliases
printf '\n[ -f ~/.bash_aliases ] && . ~/.bash_aliases\n' >> ~/.bashrc
```

Open a new shell or run `. ~/.bash_aliases`.

## What you get

| Group | Aliases | Purpose |
| --- | --- | --- |
| ls | `ls` `ll` `la` `l` `lt` | color, long, hidden, recent-first listings |
| grep | `grep` `fgrep` `egrep` `rgrep` | color and recursive search |
| git | `gs` `gd` `gds` `gl` `gla` `gb` | status, diff, log, branches |
| git | `gco` `gsw` `gp` `gf` `ga` `gc` `gca` | checkout, switch, pull, fetch, add, commit |

## Commands

`bin/alias-lint.sh` checks the alias file and metadata. It exits non-zero on a missing alias or malformed JSON.

`tests/aliases_test.sh` runs the lint step and sources the alias file in a subshell.

```sh
bin/alias-lint.sh
tests/aliases_test.sh
```

## Environment

| Name | Default | Effect |
| --- | --- | --- |
| `BASH_ALIASES_SAFE` | `0` | when set to `1`, removes the ls and grep aliases after sourcing |

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | checks passed |
| `1` | missing file, bad metadata, or missing alias |
| `2` | unused; reserved for future argument handling |

## Example

```sh
$ bin/alias-lint.sh
alias-lint: ok
$ tests/aliases_test.sh
aliases-test: ok
```

## Notes

- The entry file is `.bash_aliases`; keep it sourced from `~/.bashrc`.
- The lint script uses Python's standard `json` module only.
- The alias set targets Bash. The helper scripts use Bash features such as `BASH_SOURCE`.
- No network calls, downloads, or package installs are made.
