# .dotfiles

## Instructions for zsh

Install zsh, Git, fzf (a version that supports `fzf --zsh`), zoxide, tmux, and Neovim before loading the config. On macOS with Homebrew:

```sh
brew install zsh git fzf zoxide tmux neovim coreutils fd
```

On Linux, install these with your package manager. If its fzf is too old for `fzf --zsh`, install a newer version. GNU `ls` is required by the aliases and fzf previews.

Clone this repository to the path used by the config:

```sh
git clone https://github.com/MaxMcKelvey/.dotfiles.git ~/.dotfiles
```

Add the following to `~/.zshrc` (keep any existing settings you need). On macOS, put the coreutils PATH line before the source line so `ls` resolves to GNU ls. Ensure Homebrew is on PATH first; omit the PATH line on Linux.

```sh
export PATH="$(brew --prefix coreutils)/libexec/gnubin:$PATH"
source ~/.dotfiles/.zshrc
```

Start a new zsh session. With Git and network access, the config installs Zinit and loads Powerlevel10k and the plugins automatically. Complete the Powerlevel10k wizard; configure a compatible Nerd Font in your terminal if prompted. Run `p10k configure` to rerun it.

## Instructions for nvim

Back up any existing `~/.config/nvim` first. Install Neovim 0.12.0 or later and Git, then link the config:

```sh
mkdir -p ~/.config
ln -s ~/.dotfiles/.config/nvim ~/.config/nvim
```

If migrating from Packer, move `~/.local/share/nvim/site/pack/packer` and any `~/.config/nvim/plugin/packer_compiled.lua` to backups outside Neovim's runtime path before starting, so the old plugins are not loaded alongside lazy.nvim.

Open `nvim` (or `n` after loading the zsh config) with Git and network access. The config bootstraps lazy.nvim and installs the plugins automatically. Wait for installation to finish, then restart Neovim. Use `:Lazy sync` to install or update plugins later. Treesitter requires a C compiler and tree-sitter-cli 0.26.1 or later; install ripgrep for Telescope's live grep.

LuaSnip is installed automatically by lazy.nvim for completion snippets. On macOS, install the Treesitter CLI with Homebrew:

```sh
brew install tree-sitter-cli
```

On Linux, install tree-sitter-cli 0.26.1 or later with your package manager.

Configured Tree-sitter parsers install automatically on startup. For other languages, use `:TSInstall <language>`.


### Work Config

Create the file `.config/nvim/lua/work-config.lua`

Currently supported options:

```lua
NO_TREESITTER = true -- disables treesitter for your user (good if you can't download lsps)
```

And then add whatever else you'd like!

## prmon (PR dashboard)

`bin/prmon` is a terminal dashboard for your open GitHub PRs and recently merged ones. It only needs
Python 3 (standard library) and the GitHub CLI (`gh auth login`). `.zshrc` adds `bin/` to `PATH`.

- Home screen: draft/open, CI running/done, CI failures, merge conflicts, and the review status of
  reviewers you track per PR (`✓` approved, `✗` changes requested, `…` waiting, `~` commented)
- `⏎` details, `a` add reviewer(s): requests their review on GitHub and tracks them (tracked
  reviewers are always a subset of the PR's GitHub reviewers), `x` untrack, `o` open in browser,
  `y` copy URL, `r` refresh, `q` quit
- `M` toggles "merge when approved": once every tracked reviewer approves and CI passes, prmon
  merges (one attempt per head commit). `m` merges now. `T` switches the repo's merge mode:
  standard (`gh pr merge` with the repo's default method, which joins GitHub's merge queue if
  required) or mergify (comments `@mergifyio queue`). Mergify repos are detected automatically,
  and queue status is shown in the merge column
- `f` reruns failed GitHub Actions jobs on the selected PR (after confirming). `A` toggles
  auto-rerun (`↻`): while prmon is running, each failed workflow run is retried at most once
- Options: `--days N` merged window (default 7), `--interval S` auto-refresh (default 60),
  `--hostname HOST` for GitHub Enterprise (or `GH_HOST`), `--once` plain-text output
- Tracked reviewers are stored in `~/.config/prmon/reviewers.json`

## Instructions for tmux

Install tmux, Git, and zsh first. The config sets `/usr/bin/zsh` as tmux's default shell; adjust that path if zsh is elsewhere. Back up any existing `~/.tmux.conf`, then link the config and install TPM:

```sh
ln -s ~/.dotfiles/.tmux.conf ~/.tmux.conf
mkdir -p ~/.tmux/plugins
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Start `tmux` (or run `tmux source-file ~/.tmux.conf` in an existing session). Press `Ctrl-Space`, release it, then press `I` (Shift-i) to install the configured plugins with TPM. The prefix is `Ctrl-Space`, not the default `Ctrl-b`.

<br/>
---

## Condensed instructions for Ubuntu

Install these packages, then follow the zsh, Neovim, and tmux sections above. The Neovim PPA supplies a newer stable release:

```sh
sudo apt update
sudo apt install -y software-properties-common
sudo add-apt-repository ppa:neovim-ppa/stable
sudo apt update
sudo apt install -y git zsh build-essential neovim tmux fzf zoxide ripgrep fd-find
```

Check that `fzf --zsh` works; if the Ubuntu package is too old, install a newer fzf. If you need Node.js, install a supported LTS version using the official Node.js instructions.

## Caps Lock to Escape Instructions (Windows)

Go to [https://www.autohotkey.com/](https://www.autohotkey.com/), download V2, and do the installation.

In File Explorer, right-click and choose New → AutoHotkey Script.

Open the script in a text editor, paste the following, and save it:

```ahk
#Requires AutoHotkey v2.0
; Make Caps Lock act as Escape unless Shift is held (AHK v2)

CapsLock:: {
    if GetKeyState("Shift", "P")
        Send("{CapsLock}")  ; If Shift is held, send normal CapsLock
    else
        Send("{Escape}")    ; Otherwise, send Escape
}



; Remap Copilot key (F23 / sc06E) to Left Ctrl
sc06E::Ctrl


; Alt + `  → next window of the same app
!`::CycleAppWindow(1)
; Alt + Shift + `  → previous window of the same app
+!`::CycleAppWindow(-1)

CycleAppWindow(dir := 1) {
    active := WinExist("A")
    if !active
        return

    exe := WinGetProcessName("ahk_id " active)
    if !exe
        return

    DetectHiddenWindows false

    ; Collect all visible, non-tool windows for the same executable
    wins := WinGetList("ahk_exe " exe)
    filtered := []
    for hwnd in wins {
        style := WinGetStyle("ahk_id " hwnd)        ; WS_VISIBLE = 0x10000000
        ex    := WinGetExStyle("ahk_id " hwnd)      ; WS_EX_TOOLWINDOW = 0x00000080
        if !(style & 0x10000000)            ; not visible
            continue
        if (ex & 0x00000080)                ; skip tool/utility windows
            continue
        filtered.Push(hwnd)
    }

    if filtered.Length <= 1
        return

    ; Find current window index in the filtered list
    idx := 0
    for i, hwnd in filtered {
        if (hwnd = active) {
            idx := i
            break
        }
    }
    if (idx = 0)
        idx := 1

    ; Compute next/previous index (wrap around)
    nextIdx := (dir > 0) ? (idx + 1) : (idx - 1)
    if (nextIdx > filtered.Length)
        nextIdx := 1
    if (nextIdx < 1)
        nextIdx := filtered.Length

    target := filtered[nextIdx]
    if (WinGetMinMax("ahk_id " target) = -1)  ; if minimized, restore first
        WinRestore "ahk_id " target
    WinActivate "ahk_id " target
}
```

Double click to run!

Press `Win + R` → type `shell:startup` → Enter.

Copy the script into this folder for it to run on startup!
