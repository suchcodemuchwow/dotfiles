# dotfiles

My macOS setup: shell config, Homebrew apps and app settings (via [Mackup](https://github.com/lra/mackup)).

## Layout

| Path | What |
| --- | --- |
| `tilde/.zshrc` | Shell entrypoint, symlinked to `~/.zshrc` |
| `zsh/` | `env.zsh`, `aliases.zsh`, `functions.zsh` sourced by `.zshrc` |
| `bin/` | Small scripts, added to `PATH` |
| `setup/Brewfile` | Everything installed with Homebrew (formulae, casks, VS Code extensions) |
| `setup/runtimes.sh` | Node (fnm), Bun, Java (SDKMAN) and global JS packages |
| `setup/packages/` | Lists of global npm / pnpm / bun packages and SDKMAN versions (refreshed by `backup-mac`) |
| `setup/macos.sh` | Optional macOS defaults (review before running) |
| `tilde/.mackup.cfg` | Mackup config (allowlist only) |
| `mackup-apps/` | Custom Mackup app definitions that skip credentials and personal data |
| `mackup/` | The backed-up app settings (git, VS Code, Ghostty, Terminal, Moom, Biome, OpenCode incl. AGENTS.md + flashcard rules) |

Machine-specific shell config goes in `~/.zshrc.local` (not tracked).

## New Mac

```shell
xcode-select --install
git clone https://github.com/suchcodemuchwow/dotfiles.git ~/Developer/dotfiles
~/Developer/dotfiles/setup.sh
```

## Formatting

Biome is the formatter (not Prettier). Its global config lives at `~/Library/Application Support/biome/biome.json`
(backed up by Mackup) and applies to projects that have no `biome.json` of their own.

## Global JS packages

Install global packages with **pnpm** (`pnpm add -g <pkg>`), not npm. `backup-mac` records the npm, pnpm and bun
lists in `setup/packages/` and `setup/runtimes.sh` reinstalls them on a new Mac.

## Updating

`backup-mac` does it all safely: runs `mackup backup`, refreshes the Brewfile, scans for secrets/personal data
and makes a **local** commit (it never pushes). It runs weekly (Sundays 10:00) via launchd.

```shell
backup-mac              # run now
backup-mac --check      # only scan what is in the repo
backup-mac --install    # (re)create the weekly schedule; --uninstall removes it
git push                # after reviewing the commit
```

## What is intentionally NOT backed up

Credentials and personal data: SSH keys and config, `gh`/Docker/Codex/OpenCode auth tokens, Moom license,
mail and database client data. The Mackup config is an allowlist, so new apps are never picked up automatically.
Sign in to those again on a new machine.
