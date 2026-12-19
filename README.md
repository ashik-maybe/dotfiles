# Dotfiles

This repo stores shell, terminal, and editor configuration. GNU Stow links these files into your home directory.

## Prerequisites

| Program | Purpose | Source |
|---|---|---|
| fish | Shell | System package |
| stow | Symlink manager | System package |
| git | Version control | System package |
| curl | Install mise | System package |
| nano | Default `$EDITOR` (quick edits) | System package |
| zed | Preferred `$VISUAL`/full editor (optional) | System package / Flatpak |
| less, tree, fontconfig | Pager, `lt` fallback, font cache | System package |
| mise | Tool/runtime manager (installs the rest) | `curl https://mise.run \| sh` |

Optional (install if you use them): `podman`/`podman-compose`, `aria2`, `ffmpeg`, `mpv`, archive tools (`zip`, `unzip`, `p7zip`, `zstd`).

## Install

### 1. Install base packages

Fedora:

```bash
sudo dnf install fish stow git curl nano less tree fontconfig
```

Linux Mint / Ubuntu:

```bash
sudo apt install fish stow git curl nano less tree fontconfig
```

### 2. Set Fish as your login shell

```bash
chsh -s "$(which fish)"
```

Log out and back in (or start a new terminal) so the new shell takes effect.

### 3. Clone and stow

```bash
cd ~
git clone https://github.com/ashik-maybe/dotfiles ~/dotfiles
cd ~/dotfiles
stow --no-folding .
```

`--no-folding` links files (not whole directories), so runtime state like `fish_variables` and local app state stay in `~/.config` instead of inside the repo.

If you already have conflicting files in `~/.config`, back them up first. Use `stow --adopt --no-folding .` only if you understand that it moves existing files into the repo.

### 4. Install mise-managed tools

```bash
curl https://mise.run | sh
exec fish
mise install
```

This installs the tools declared in `.config/mise/config.toml` (runtimes, CLI tools, Android SDK tools, etc.). After install, open a new fish shell so completions and tool paths are fresh.

Optional completions:

```bash
mkdir -p ~/.config/fish/completions
mise completion fish > ~/.config/fish/completions/mise.fish
```

### 5. Android setup (optional)

```bash
mise run android:setup
mise run doctor
adb version
```

`android-sdk` is managed by mise; `mise run android:setup` installs `platform-tools` and accepts licenses.

### 6. GitHub CLI (optional)

```bash
gh auth login
gh auth setup-git
```

## Fonts

Fonts live in `.fonts/`. Stow links them to `~/.fonts`. Fontconfig picks them up automatically. Run `fc-cache -fv` only if a terminal does not see the font.

## Daily workflow

- `ls` / `ez` / `lt` / `l` / `ll` / `la`: listing helpers (prefer mise-managed `eza`; fall back to local `tree`/`ls`).
- `ff <pattern>` / `fn <pattern>`: fast name search (prefer `fd`; fall back to local `find`).
- `fd`: file finder with hidden files included and `.git` excluded (fd/fdfind).
- `rg`: ripgrep with smart case (falls back to local `grep` wrapper).
- `z` / `zi`: zoxide directory jumps (initialized on interactive shell startup).
- `Ctrl-T` / `Alt-C` / `Ctrl-R`: fzf pickers (prefer `fd`/`bat`/`eza`; fall back to fzf defaults/local `sed`/`ls`).
- `lg` or `g`: lazygit.
- `ghelp` / `phelp`: show git/podman abbreviations.

Mise-managed tools are preferred when present; local preinstalled tools remain fallbacks.

## Mise tasks

Project/global task helpers from `.config/mise/config.toml`:

```bash
mise run doctor
mise run check

mise run py:sync
mise run py:add -- <package>
mise run py:check
mise run py:fix
mise run py:test

mise run ts:install
mise run ts:check
mise run ts:fmt
mise run ts:test

mise run android:setup
mise run android:connect <ip[:port]>
mise run android:logcat
mise run android:ip
mise run android:screen
mise run android:clear <package.name>
```

Fish abbreviations for common Android tasks: `adev`, `asetup`, `acon`, `alog`, `aip`, `ascr`, `aclr`.

## Config notes

- Fish is the main shell config: `.config/fish/config.fish`, `.config/fish/conf.d/`, `.config/fish/functions/`.
- Mise is the tool/runtime hub: `.config/mise/config.toml`.
- Editor policy: `$EDITOR=nano` for quick terminal edits; `$VISUAL=zed --wait` for full editor sessions. Lazygit uses `.config/lazygit/edit.sh` (Zed when available, nano fallback).
- Git defaults are tracked in `.config/git/config`; keep personal identity in `~/.gitconfig` or `~/.gitconfig.local`.
- Bat defaults are tracked in `.config/bat/config` (Catppuccin Latte/Macchiato auto theme).
- Terminals (Alacritty/Kitty/Foot) share common keybindings: `Ctrl+Shift+C/V` copy/paste, `Ctrl+Shift+=/-/0` font scale (+ keypad variants), `F11` fullscreen. Terminal bells stay enabled for agent notifications.
- Zellij: Catppuccin light/dark auto-switch (`theme_dark`/`theme_light`), `Ctrl+g` lock mode, `Alt+g` floating Lazygit.
- App configs tracked here include Fish, Git, Zellij, mise, bat, btop, lazygit, mpv, Alacritty, Kitty, Foot, VSCodium, and Zed.
- Runtime/machine files (`fish_variables`, completions, lazygit state, VSCodium runtime, `*.local`) are ignored by git and excluded from Stow.

## Troubleshooting

- Config not applied: run `stow --no-folding .` again, then start a new fish shell.
- Stow conflict: back up the existing file in `~`, then restow. Use `--adopt` only if you intend to move that file into the repo.
- Missing command: run `mise install`, then `mise doctor`.
- Android `adb` missing: run `mise run android:setup`.
- Fonts missing: run `fc-cache -fv`.
- Existing machine with folded stow symlinks: back up `~/.config`, then migrate carefully (for example restow with `--no-folding`).

<details>
<summary>CONTEXT</summary>

This repo is the source of truth. The source of truth is the master copy.

Stow is a symlink manager. Stow links files from this repo into your home directory.

A tracked file is a file that this repo stores. A runtime file is a file that a tool creates at run time. Runtime files include secrets, tokens, sessions, cache, and logs. The AI does not commit runtime files. The AI does not stow runtime files. `.gitignore` excludes runtime files. `.stow-local-ignore` excludes runtime files from Stow.

</details>
