#!/bin/bash
# Bootstrap a new Mac from this repo. Safe to re-run; existing files are backed up as *.backup.
#   git clone https://github.com/suchcodemuchwow/dotfiles.git ~/Developer/dotfiles
#   ~/Developer/dotfiles/setup.sh
set -euo pipefail

DOTFILES="$HOME/Developer/dotfiles"
cd "$DOTFILES"

step() { printf '\n==> %s\n' "$1"; }

link() { # link <source> <target>
  local src=$1 dst=$2
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then echo "ok   $dst"; return; fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then mv "$dst" "$dst.backup"; echo "backup $dst -> $dst.backup"; fi
  ln -s "$src" "$dst" && echo "link $dst -> $src"
}

step "Xcode Command Line Tools"
xcode-select -p &>/dev/null || { xcode-select --install; echo "Re-run this script after the install finishes."; exit 0; }

step "Homebrew"
if ! command -v brew &>/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

step "Apps, tools, VS Code extensions (setup/Brewfile)"
brew bundle --file="$DOTFILES/setup/Brewfile"

step "Runtimes and global packages (Node, Bun, Java, pnpm/npm/bun packages)"
"$DOTFILES/setup/runtimes.sh" || echo "runtimes.sh reported problems; re-run it later"

step "Shell and Mackup config"
touch "$HOME/.hushlogin"   # quiet terminal: no "Last login" line
link "$DOTFILES/tilde/.zshrc" "$HOME/.zshrc"
link "$DOTFILES/tilde/.ripgreprc" "$HOME/.ripgreprc"
link "$DOTFILES/tilde/.tldrrc" "$HOME/.tldrrc"
link "$DOTFILES/tilde/.mackup.cfg" "$HOME/.mackup.cfg"
link "$DOTFILES/mackup-apps" "$HOME/.mackup"

step "Touch ID for sudo"
if grep -qs '^auth.*pam_tid.so' /etc/pam.d/sudo_local; then
  echo "ok   already enabled"
elif [ -f /etc/pam.d/sudo_local.template ]; then
  sed 's/^#\(auth.*pam_tid\.so\)/\1/' /etc/pam.d/sudo_local.template | sudo tee /etc/pam.d/sudo_local > /dev/null \
    && echo "enabled Touch ID for sudo"
fi

step "SSH: keep keys in the agent and Keychain"
mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"
touch "$HOME/.ssh/config" && chmod 600 "$HOME/.ssh/config"
if grep -qs 'AddKeysToAgent' "$HOME/.ssh/config"; then
  echo "ok   already configured"
else
  printf '\nHost *\n  IgnoreUnknown UseKeychain\n  AddKeysToAgent yes\n  UseKeychain yes\n' >> "$HOME/.ssh/config"
  echo "added AddKeysToAgent/UseKeychain to ~/.ssh/config"
fi

step "Restore app settings with Mackup"
echo "This overwrites git, VS Code, Ghostty, Terminal, Moom and OpenCode settings with the repo copy."
read -r -p "Run 'mackup restore'? [y/N] " yn
[[ "$yn" =~ ^[Yy]$ ]] && mackup restore

step "Weekly backup schedule"
"$DOTFILES/bin/backup-mac" --install

cat <<'MSG'

Done. Manual steps left:
  - git identity is the GitHub noreply address (see ~/.gitconfig); `gh auth login`
  - Create ~/.zshrc.local for machine-specific paths/aliases (not tracked)
  - Kokoro TTS model files (~/AI/models/kokoro-v1.0.onnx, ~/AI/models/voices-v1.0.bin) are not in the repo
  - Sign in to Bitwarden / Raycast (import settings) and OpenCode (auth is NOT backed up)
  - OpenCode's claude-agent provider needs the Claude Code CLI + its login:
      curl -fsSL https://claude.ai/install.sh | bash   # then run `claude` once and sign in
  - Optional: ./setup/macos.sh to apply macOS defaults (review it first)
MSG
