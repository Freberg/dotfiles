# Theming System

This document describes the theming system used in this dotfiles repository,
including the `change_theme.sh` script and the structure of theme-related files.

## `change_theme.sh` Script

The [`change_theme.sh`](change_theme.sh) script is the central
component for switching themes across the system. It takes a single argument:
the name of the theme to apply (e.g., `dracula`, `nord`). Running it without
arguments lists the available themes.

### Available Themes

The currently supported themes are:

- Carbonfox
- Dracula
- Everforest
- Gruvbox Dark
- Gruvbox Light
- Kanagawa
- Kanagawa Dragon
- Nightfox
- Nord
- Tokyo Night

### How it Works

1.  **Symlinking Configuration Files**: For each component with theme-specific
    files (`env`, `css`, `kitty`, and the wallpaper directory), the script
    creates/updates a `current` symlink within the component directory pointing
    to the active theme's files (e.g., `~/.config/theme/env/current` ->
    `~/.config/theme/env/nord`). Applications load their theme by referencing
    `current`, which changes when a new theme is applied.

2.  **Compositor Border Colors**: The script reads the selected GTK theme's
    colors from its `gtk-4.0/gtk.css` (`theme_selected_bg_color` /
    `theme_bg_color`) and generates:
    - `~/.config/theme/niri/current.kdl` with Niri border colors.
    - `~/.config/theme/hypr/current.lua` with Hyprland border colors.

3.  **Application Reloads**:
    - Sends `SIGUSR2` to Waybar instances to reload styles.
    - Sends `SIGUSR1` to Kitty to trigger a config reload.
    - Touches `~/.config/wezterm/wezterm.lua` to make WezTerm reload its config.
    - Reloads the notification center via `swaync-client -rs` (if available).
    - Applies the new wallpaper with `awww`/`swww` (if available), using
      `~/.config/wallpaper/current` with a wipe transition.
    - Updates the GNOME GTK theme and light/dark color scheme via `gsettings`
      (if available).

### Usage

To change the theme, run the script with the desired theme name:

```bash
./theme/change_theme.sh nord
```

## Theme Directory Structure

The `theme/` directory organizes theme-specific configurations for various
components:

- `theme/env/`: Theme-specific environment variables (sourced by other
  applications, e.g. terminal color schemes).
- `theme/css/`: Global CSS styles per theme (e.g. for GTK/web views).
- `theme/kitty/`: Kitty terminal color schemes per theme.
- `theme/hypr/`: Generated Hyprland border color config (`current.lua`).
- `theme/niri/`: Generated Niri border color config (`current.kdl`).
- `theme/env.sh`: Helper script sourced by `change_theme.sh`.
- `theme/change_theme.sh`: The theme switching script.

Each component that varies per theme contains a subdirectory with the
theme-specific files plus the `current` symlink. Wallpapers are managed in
`~/.config/wallpaper/` with corresponding theme-specific images.

On the NixOS side, additional themes are defined declaratively under
[`flake/home-manager/themes/`](../flake/home-manager/themes) (terminal emulator
themes and GTK themes).

## Integrated Components

The theming system currently supports:

- **Environment Variables (`env`)**: Theme-specific environment variables that
  can be sourced by other applications.
- **CSS**: Global CSS styles per theme.
- **Kitty**: Terminal emulator color schemes.
- **WezTerm**: Terminal reloaded on theme change.
- **Waybar**: Status bar reloaded on theme change.
- **Hyprland**: Window border colors.
- **Niri**: Window border colors.
- **swaync**: Notification center reloaded on theme change.
- **GTK**: System GTK theme and light/dark scheme via gsettings.
- **Wallpaper**: Sets the desktop background via awww/swww.
