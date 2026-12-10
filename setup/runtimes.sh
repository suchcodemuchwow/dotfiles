#!/bin/bash
# Install language runtimes and global JS packages. Safe to re-run.
#   Node   -> fnm (installed by the Brewfile)
#   Bun    -> Homebrew
#   Java   -> SDKMAN (versions listed in setup/packages/sdkman.txt)
#   Global JS packages -> setup/packages/{npm,pnpm,bun}.txt (refreshed by `backup-mac`)
# Convention: install new global packages with pnpm (`pnpm add -g <pkg>`), not npm.
set -uo pipefail

DOTFILES="$HOME/Developer/dotfiles"
PK="$DOTFILES/setup/packages"
NODE_MAJOR=24

step() { printf '\n==> %s\n' "$1"; }

# brew may not be on PATH in a fresh shell
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$("$b" shellenv)" && break; done

step "Node $NODE_MAJOR (fnm)"
if command -v fnm &>/dev/null; then
  eval "$(fnm env)"
  fnm install "$NODE_MAJOR" && fnm default "$NODE_MAJOR" && fnm use "$NODE_MAJOR"
else
  echo "fnm not found (run the Brewfile first)"
fi

step "Bun"
command -v bun &>/dev/null && echo "ok   bun $(bun --version)" || brew install bun

step "pnpm home"
export PNPM_HOME="$HOME/Library/pnpm"; mkdir -p "$PNPM_HOME"; export PATH="$PNPM_HOME/bin:$PNPM_HOME:$HOME/.bun/bin:$PATH"

step "SDKMAN + Java"
if [ ! -d "$HOME/.sdkman" ]; then
  curl -s "https://get.sdkman.io?rcupdate=false" | bash   # rcupdate=false: don't touch ~/.zshrc (it is a repo symlink)
fi
if [ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]; then
  # SDKMAN needs bash 4+ or zsh; macOS ships bash 3.2, so run it under zsh.
  SDKMAN_LIST="$PK/sdkman.txt" zsh -c '
    export sdkman_auto_answer=true
    source "$HOME/.sdkman/bin/sdkman-init.sh"
    while read -r candidate version; do
      [ -n "$candidate" ] && sdk install "$candidate" "$version"
    done < "$SDKMAN_LIST"
  '
fi

install_list() { # install_list <file> <command...>
  local file=$1; shift
  [ -s "$file" ] || { echo "skip (empty): ${file##*/}"; return 0; }
  grep -vE '^[[:space:]]*(#|$)' "$file" | xargs "$@"
}

step "Global packages: pnpm / bun / npm"
command -v pnpm &>/dev/null && install_list "$PK/pnpm.txt" pnpm add -g
command -v bun  &>/dev/null && install_list "$PK/bun.txt"  bun add -g
command -v npm  &>/dev/null && install_list "$PK/npm.txt"  npm install -g

echo; echo "Runtimes done."
