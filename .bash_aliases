# shellcheck shell=bash
# Small interactive alias set for Bash.
# Source from ~/.bashrc with:
#   [ -f ~/.bash_aliases ] && . ~/.bash_aliases

# ls: readable listings without extra tools.
alias ls='ls --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias lt='ls -alFtr'

# grep: keep color in interactive shells.
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias rgrep='grep -R --color=auto'

# git: short commands for the common checks.
alias gs='git status -sb'
alias gd='git diff --stat'
alias gds='git diff --stat --staged'
alias gl='git log --oneline --decorate -n 12'
alias gla='git log --oneline --decorate --all -n 20'
alias gb='git branch --sort=-committerdate'
alias gco='git checkout'
alias gsw='git switch'
alias gp='git pull --ff-only'
alias gf='git fetch --prune'
alias ga='git add'
alias gc='git commit'
alias gca='git commit --amend --no-edit'

# guard: avoid replacing commands when aliases are not wanted.
if [ "${BASH_ALIASES_SAFE:-0}" = "1" ]; then
  unalias ls ll la l lt 2>/dev/null || true
  unalias grep fgrep egrep rgrep 2>/dev/null || true
fi

# helper: show the alias block in a readable form.
alias_show() {
  printf '%s\n' "ls: ll la l lt" "grep: grep fgrep egrep rgrep" "git: gs gd gds gl gla gb gco gsw gp gf ga gc gca"
}

# helper: print the file that defines these aliases.
alias_source() {
  printf '%s\n' "${BASH_SOURCE[0]:-$HOME/.bash_aliases}"
}
