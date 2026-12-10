# dotfiles

My macOS setup: shell config, Homebrew apps and app settings (via [Mackup](https://github.com/lra/mackup)).

## Layout

| Path | What |
| --- | --- |
| `tilde/.zshrc` | Shell entrypoint, symlinked to `~/.zshrc` |
| `zsh/` | `env.zsh`, `aliases.zsh`, `functions.zsh` sourced by `.zshrc` |
| `bin/` | Small scripts, added to `PATH` |
| `setup/Brewfile` | Everything installed with Homebrew (formulae, casks, VS Code extensions) |
| `setup/macos.sh` | Optional macOS defaults (review before running) |
| `tilde/.mackup.cfg` | Mackup config (allowlist only) |
| `mackup-apps/` | Custom Mackup app definitions that skip credentials and personal data |
| `mackup/` | The backed-up app settings (git, VS Code, Ghostty, tmux, Terminal, Moom, OpenCode) |

Machine-specific shell config goes in `~/.zshrc.local` (not tracked).

## New Mac

```shell
xcode-select --install
git clone https://github.com/suchcodemuchwow/dotfiles.git ~/Developer/dotfiles
~/Developer/dotfiles/setup.sh
```

## Updating

```shell
mackup backup                                              # copy current app settings into mackup/
brew bundle dump --file=setup/Brewfile --force             # refresh the Brewfile
git diff                                                   # review: nothing personal or secret
git add -A && git commit -m "Update dotfiles" && git push
```

## What is intentionally NOT backed up

Credentials and personal data: SSH keys and config, `gh`/Docker/Codex/OpenCode auth tokens, Moom license,
mail and database client data. The Mackup config is an allowlist, so new apps are never picked up automatically.
Sign in to those again on a new machine.
