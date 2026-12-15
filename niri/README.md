# Niri Configuration

This document outlines the Niri scrollable-tiling compositor setup. The
configuration lives in `niri/config.kdl` and `niri/bindings.kdl`.

The main modifier key is `Mod` (`SUPER`).

## Keybindings

| Keybinding                | Action                                       | Niri Action                                            |
| :------------------------ | :------------------------------------------- | :----------------------------------------------------- |
| `Mod + C`                 | Close active window                          | `close-window`                                         |
| `Mod + T`                 | Toggle fullscreen                            | `fullscreen-window`                                    |
| `Mod + Tab`               | Toggle overview                              | `toggle-overview`                                      |
| `Mod + H`                 | Focus column left                            | `focus-column-left`                                    |
| `Mod + L`                 | Focus column right                           | `focus-column-right`                                   |
| `Mod + J`                 | Focus window/workspace down                  | `focus-window-or-workspace-down`                       |
| `Mod + K`                 | Focus window/workspace up                    | `focus-window-or-workspace-up`                         |
| `Mod + Shift + H`         | Move column left                             | `move-column-left`                                     |
| `Mod + Shift + L`         | Move column right                            | `move-column-right`                                    |
| `Mod + Shift + J`         | Move window down or to workspace below       | `move-window-down-or-to-workspace-down`                |
| `Mod + Shift + K`         | Move window up or to workspace above         | `move-window-up-or-to-workspace-up`                    |
| `Mod + [0-9]`             | Switch to workspace                          | `focus-workspace [0-9]`                                |
| `Mod + Shift + [0-9]`     | Move column to workspace                     | `move-column-to-workspace [0-9]`                       |
| `Mod + Shift + P`         | Move column to monitor below                 | `move-column-to-monitor-down`                          |
| `Mod + Shift + N`         | Move column to monitor above                 | `move-column-to-monitor-up`                            |
| `Mod + Wheel Scroll Down` | Scroll to workspace below                    | `focus-workspace-down`                                 |
| `Mod + Wheel Scroll Up`   | Scroll to workspace above                    | `focus-workspace-up`                                   |
| `Mod + D`                 | Toggle preset column width (resize)          | `switch-preset-column-width`                           |
| `Mod + F`                 | Expand column to available width             | `expand-column-to-available-width`                     |
| `Mod + Q`                 | Launch terminal                              | `kitty`                                                |
| `Mod + R`                 | Launch application launcher                  | `~/.config/scripts/ui/app_menu.sh` (fzf-based)         |
| `Mod + V`                 | Paste from cliphist                          | `~/.config/scripts/ui/cliphist_menu.sh`                |
| `Mod + P`                 | Screenshot area to clipboard                 | `grimshot copy area`                                   |
| `Mod + Alt + P`           | Annotate screenshot area with Satty          | `grimshot save area - \| satty --early-exit -f - -o -` |
| `Mod + O`                 | OCR screenshot area (copy text to clipboard) | `grimshot` + `tesseract` + `wl-copy`                   |
| `Mod + Alt + B`           | Toggle Waybar                                | `pkill waybar \|\| waybar`                             |
| `Mod + Alt + T`           | Theme switcher menu                          | `~/.config/scripts/ui/theme_menu.sh`                   |
| `XF86AudioRaiseVolume`    | Increase volume                              | `pamixer -u -i 5`                                      |
| `XF86AudioLowerVolume`    | Decrease volume                              | `pamixer -u -d 5`                                      |
| `XF86AudioMute`           | Mute/unmute volume                           | `pamixer -t`                                           |
| `XF86MonBrightnessUp`     | Increase brightness                          | `brightnessctl s +5%`                                  |
| `XF86MonBrightnessDown`   | Decrease brightness                          | `brightnessctl s 5%-`                                  |
| `Mod + M`                 | Quit Niri                                    | `quit`                                                 |
| `Mod + Alt + L`           | Lock screen                                  | `hyprlock`                                             |
| `Lid close`               | Lock screen on lid close (laptop)            | `hyprlock`                                             |

## Startup Applications

On startup, Niri launches:

- **Waybar**: Status bar.
- **awww-daemon / swww**: Wallpaper management (`~/.config/wallpaper/current`).
- **swaync**: Notification center/daemon.
- **wl-paste + cliphist**: Clipboard history (text and images).
- **Kitty** (hidden, with remote control enabled).

Border colors are generated from the active system theme; see
[theme](../theme/README.md).
