# Dotfiles

Fish, terminal, and editor configs for my Linux machines. Managed with [GNU Stow](https://www.gnu.org/software/stow/) and [mise](https://mise.jdx.dev/).

## Fresh install

1. **Base packages**

   Fedora:
   ```bash
   sudo dnf install fish stow git curl nano less tree fontconfig
   ```

   Linux Mint / Ubuntu:
   ```bash
   sudo apt install fish stow git curl nano less tree fontconfig
   ```

2. **Set Fish as the login shell**
   ```bash
   chsh -s "$(which fish)"
   ```
   Log out and back in.

3. **Clone and stow**
   ```bash
   git clone https://github.com/ashik-maybe/dotfiles ~/dotfiles
   cd ~/dotfiles
   stow --no-folding .
   ```
   `--no-folding` links files (not whole directories), so local runtime state stays in `~/.config`. If stow reports conflicts, back up the existing files first; use `--adopt --no-folding .` only if you want to pull them into this repo.

4. **Install mise-managed tools**
   ```bash
   curl https://mise.run | sh
   exec fish
   mise install
   ```

## Optional

- **Android:** `mise run android:setup` (then `mise run doctor` / `adb version`)
- **GitHub CLI:** `gh auth login && gh auth setup-git`

## Notes

- Fonts live in `.fonts/`; run `fc-cache -fv` only if a terminal doesn't see them.
- Editor: `$EDITOR=nano` for quick edits, `$VISUAL="zed --wait"` for full editor sessions.
- Mise-managed tools are preferred when available; local system tools remain fallbacks.
- Config lives in `.config/`; mise tasks live in `.config/mise/config.toml`.
- Runtime/machine files (history, completions, local state) are excluded from git and Stow.
