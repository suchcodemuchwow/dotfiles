# Managed in ~/Developer/dotfiles (tilde/.zshrc, symlinked to ~/.zshrc).
# Machine-specific bits (private paths, one-off aliases) go in ~/.zshrc.local (not tracked).

export DOTFILES="$HOME/Developer/dotfiles"

source "$DOTFILES/zsh/env.zsh"
source "$DOTFILES/zsh/aliases.zsh"
source "$DOTFILES/zsh/functions.zsh"

# Repo scripts
export PATH="$DOTFILES/bin:$PATH"

# Tools
eval "$(fnm env)"
eval "$(zoxide init zsh)"

# Completion: repo completions (remctl, reminders) + Homebrew's
fpath=("$DOTFILES/zsh/completions" "$(brew --prefix)/share/zsh/site-functions" $fpath)
autoload -Uz compinit
# Rebuild the completion cache at most once a day (so new tools' completions show up), else reuse it (fast)
if [[ -n "$HOME/.zcompdump"(#qN.mh+24) ]]; then compinit; else compinit -C; fi
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Prompt
PROMPT='%1~ %F{cyan}❯%f '

# Autosuggestions
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=yellow,bold,underline"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# pnpm: use it for global packages ->  pnpm add -g <pkg>
export PNPM_HOME="$HOME/Library/pnpm"
export PATH="$PNPM_HOME/bin:$PNPM_HOME:$PATH"

# Java / Android
export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
export ANDROID_HOME=/opt/homebrew/share/android-commandlinetools
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"

export PATH="$HOME/.local/bin:$PATH"

# Machine-specific config (untracked)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# SDKMAN (must be near the end of the file)
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"

# Prefer Homebrew tools over system-provided versions.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
