source "$HOME/Dotfiles/env.zsh"
source "$HOME/Dotfiles/aliases.zsh"
source "$HOME/Dotfiles/functions.zsh"

eval "$(fnm env)"
eval "$(zoxide init zsh)"

# bun completions
[ -s "/Users/batu/.bun/_bun" ] && source "/Users/batu/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

PROMPT='%1~ %F{cyan}❯%f '

source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=yellow,bold,underline"
export PATH="$HOME/Library/Python/3.9/bin:$HOME/Documents/blinkist:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
export ANDROID_HOME=/opt/homebrew/share/android-commandlinetools
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"
export DYLD_LIBRARY_PATH="/opt/homebrew/opt/expat/lib:$DYLD_LIBRARY_PATH"
alias frida="source ~/frida-env/bin/activate && frida"
alias frida-tools="source ~/frida-env/bin/activate"
alias activate-frida="export DYLD_LIBRARY_PATH=\"/opt/homebrew/opt/expat/lib:\$DYLD_LIBRARY_PATH\" && source ~/frida-env/bin/activate"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# Prefer Homebrew tools over system-provided versions.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
