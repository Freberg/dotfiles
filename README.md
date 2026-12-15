# Freberg's Dotfiles

![CI Build Status](https://github.com/Freberg/dotfiles/actions/workflows/flake-check.yml/badge.svg)

This repository contains my personal dotfiles. The NixOS system configuration is
managed with Nix flakes and Home Manager for a reproducible environment, while
application configurations in the top-level directories are deployed via
symlinks into `$XDG_CONFIG_HOME`.

## Features

- **Nix Flake Powered**: Reproducible NixOS configurations with Home Manager for
  user environments. Hosts: `dellXps` (desktop laptop) and `wsl`.
- **Declarative Configuration**: System and user configurations are
  declaratively defined under `flake/`.
- **Hyprland**: Hyprland Wayland compositor configuration (Lua-based).
  [Documentation](hypr/README.md)
- **Niri**: Niri scrollable-tiling Wayland compositor configuration.
  [Documentation](niri/README.md)
- **Neovim**: Personalized Neovim setup; plugins are installed from nixpkgs,
  with lazy.nvim used for plugin loading.
- **Zsh**: Custom Zsh configuration with FZF-based fuzzy completions for many
  commands. Zsh plugins are managed via Home Manager.
  [Documentation](zsh/README.md)
- **Waybar**: Status bar with modules for Hyprland and Niri, containers, VPN,
  NixOS, and more. [Documentation](waybar/README.md)
- **Theming**: System-wide color theme management across kitty, waybar,
  Hyprland, Niri, and more. [Documentation](theme/README.md)
- **Kitty / WezTerm**: Terminal emulator configurations.
- **Starship**: Cross-shell prompt.
- **Nushell**: Modern shell configuration.
- **Tmux**: Terminal multiplexer configuration.
- **swaync**: Notification center styling.
- **UI Scripts**: fzf-based interactive menus for apps, windows, cliphist,
  containers, themes, and more (`scripts/ui/`).
- **Nix Shells**: Ad-hoc development shells (`nix-shell/`), including sandboxed
  builds for AI agents.
- **Miscellaneous**: `bash/`, `bottom/` (btm), `ideavim/`, `sway/`-adjacent
  portal file chooser (`xdg-desktop-portal-termfilechooser/`).

## Installation and Usage

### Flake Setup

The flake lives in `flake/` and defines two NixOS configurations: `dellXps` and
`wsl`.

1.  **Clone the repository:**

    ```bash
    git clone https://github.com/Freberg/dotfiles
    ```

2.  **Apply the configuration:**
    ```bash
    sudo nixos-rebuild switch --flake ~/dotfiles/flake#dellXps
    ```

### Configuration Files (Symlinks)

The configuration directories (e.g. `hypr/`, `niri/`, `zsh/`) are _not_ part of
the Nix build. They are deployed as symlinks into `$XDG_CONFIG_HOME` by the
`install_dot_files.sh` script, which links every top-level directory of the
repository to `$XDG_CONFIG_HOME/<dirname>`.

1.  **Review the `install_dot_files.sh` script:** Examine the script to
    understand how it creates the symlinks. Note that it requires
    `XDG_CONFIG_HOME` to be set.

2.  **Run the installation script:**
    ```bash
    ~/dotfiles/install_dot_files.sh
    ```

Both methods should be used: the flake manages the NixOS system and Home Manager
environment, while the script manages the plain application configs.
