# Hyprland Configuration

This document outlines the Hyprland setup, including keybindings and integrated
applications. The configuration is written in Lua (`hypr/hyprland.lua`, with
keybindings in `hypr/bindings.lua`).

## Keybindings

The main modifier key is `SUPER`.

| Keybinding              | Action                                       | Command/Description                                    |
| :---------------------- | :------------------------------------------- | :----------------------------------------------------- |
| `SUPER + C`             | Close active window                          | `window.close`                                         |
| `SUPER + SHIFT + V`     | Toggle floating window                       | `window.float` (toggle)                                |
| `SUPER + SHIFT + P`     | Swap active window with master               | `layoutmsg, swapwithmaster` (master layout only)       |
| `SUPER + SHIFT + O`     | Focus master window                          | `layoutmsg, focusmaster` (master layout only)          |
| `SUPER + SHIFT + H`     | Add window to master (left)                  | `addmaster` / `swapcol l` (scrolling layout)           |
| `SUPER + SHIFT + L`     | Remove window from master (right)            | `removemaster` / `swapcol r` (scrolling layout)        |
| `SUPER + F`             | Increase master split factor / resize column | `mfact +0.25` / `colresize +conf`                      |
| `SUPER + D`             | Decrease master split factor / resize column | `mfact -0.25` / `colresize -conf`                      |
| `SUPER + B`             | Toggle between master and scrolling layout   | `layout` toggle                                        |
| `SUPER + H`             | Move focus left                              | `focus, l`                                             |
| `SUPER + L`             | Move focus right                             | `focus, r`                                             |
| `SUPER + K`             | Move focus up                                | `focus, u`                                             |
| `SUPER + J`             | Move focus down                              | `focus, d`                                             |
| `SUPER + [0-9]`         | Switch to workspace                          | `workspace, [0-9]`                                     |
| `SUPER + SHIFT + [0-9]` | Move active window to workspace              | `movetoworkspace, [0-9]`                               |
| `SUPER + CTRL + P`      | Move current workspace to previous monitor   | `movetoworkspace, -1`                                  |
| `SUPER + CTRL + N`      | Move current workspace to next monitor       | `movetoworkspace, +1`                                  |
| `SUPER + Scroll Down`   | Scroll to next workspace                     | `workspace, e+1`                                       |
| `SUPER + Scroll Up`     | Scroll to previous workspace                 | `workspace, e-1`                                       |
| `SUPER + LMB`           | Move window (drag)                           | `movewindow`                                           |
| `SUPER + RMB`           | Resize window (drag)                         | `resizewindow`                                         |
| `SUPER + Q`             | Launch terminal                              | `kitty`                                                |
| `SUPER + R`             | Launch application launcher                  | `~/.config/scripts/ui/app_menu.sh` (fzf-based)         |
| `SUPER + V`             | Paste from cliphist                          | `~/.config/scripts/ui/cliphist_menu.sh`                |
| `SUPER + P`             | Screenshot area to clipboard                 | `grimshot copy area`                                   |
| `SUPER + ALT + P`       | Annotate screenshot area with Satty          | `grimshot save area - \| satty --early-exit -f - -o -` |
| `SUPER + O`             | OCR screenshot area (copy text to clipboard) | `grimshot` + `tesseract` + `wl-copy`                   |
| `SUPER + Tab`           | Window switcher                              | `~/.config/scripts/ui/window_menu.sh`                  |
| `SUPER + ALT + B`       | Toggle Waybar                                | `pkill waybar \|\| waybar`                             |
| `SUPER + ALT + T`       | Theme switcher menu                          | `~/.config/scripts/ui/theme_menu.sh`                   |
| `XF86AudioRaiseVolume`  | Increase volume                              | `pamixer -u -i 5`                                      |
| `XF86AudioLowerVolume`  | Decrease volume                              | `pamixer -u -d 5`                                      |
| `XF86AudioMute`         | Mute/unmute volume                           | `pamixer -t`                                           |
| `XF86MonBrightnessUp`   | Increase brightness                          | `brightnessctl s +5%`                                  |
| `XF86MonBrightnessDown` | Decrease brightness                          | `brightnessctl s 5%-`                                  |
| `SUPER + M`             | Exit Hyprland                                | `exit`                                                 |
| `SUPER + ALT + L`       | Lock screen                                  | `hyprlock`                                             |
| `Lid Switch`            | Lock screen on lid close (laptop)            | `hyprlock`                                             |

## Startup Applications

On `hyprland.start`, Hyprland launches:

- **Waybar**: Status bar.
- **awww-daemon / swww**: Wallpaper management (`~/.config/wallpaper/current`).
- **swaync**: Notification center/daemon.
- **wl-paste + cliphist**: Clipboard history (text and images).
- **Cursor**: `Bibata-Modern-Ice` via `hyprctl setcursor`.

## Integrated Applications

The following applications are integrated and launched by Hyprland:

- **Kitty**: The default terminal emulator.
- **Scripts (`scripts/ui/`)**: fzf-based menus for application launching, window
  switching, cliphist, and theme switching.
- **Cliphist**: Clipboard manager.
- **Grimshot**: Screenshot utility, combined with **Satty** (annotation) and
  **Tesseract** (OCR).
- **Pamixer**: Audio control.
- **Brightnessctl**: Screen brightness control.
- **Hyprlock**: Screen locker.

Border colors are set dynamically from the active system theme; see
[theme](../theme/README.md).
