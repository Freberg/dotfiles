# Waybar Configuration

This document describes the Waybar setup, including its modules, integrated
applications, and custom scripts.

## Modules

Waybar is configured with the following modules, listed in order of appearance
from left to right:

**Left:**

- **custom/news_ticker_launcher**: A news ticker panel. Uses
  [`news_ticker_panel.sh`](../scripts/ui/news_ticker_panel.sh) and
  [`news_ticker.sh`](../scripts/ui/news_ticker.sh).
- **hyprland/workspaces**: Displays Hyprland workspaces.
- **niri/workspaces**: Displays Niri workspaces.
- **custom/separator\_\***: Visual separators between module groups. Uses
  [`separators.sh`](../scripts/ui/separators.sh).
- **hyprland/window / niri/window**: Shows the title of the active window, with
  icon/label rewrites (Firefox, Chromium, vim, docker, terminal, etc.).

**Right:**

- **tray**: System tray for background applications.
- **custom/devpod**: Displays the number of active DevPods. Uses
  [`devpod_status.sh`](../scripts/ui/devpod_status.sh) and
  [`devpod_menu.sh`](../scripts/ui/devpod_menu.sh).
- **custom/podman**: Displays Podman container status. Uses
  [`container_status.sh`](../scripts/ui/container_status.sh) and
  [`container_menu.sh`](../scripts/ui/container_menu.sh) with the `podman`
  argument.
- **custom/docker**: Displays the number of running Docker containers. Uses
  [`docker_status.sh`](../scripts/ui/container_status.sh) and
  [`container_menu.sh`](../scripts/ui/container_menu.sh).
- **pulseaudio**: Controls audio volume.
- **pulseaudio#microphone**: Controls microphone volume.
- **battery**: Displays battery status and capacity.
- **custom/nixos**: Shows NixOS build status. Uses
  [`nixos_status.sh`](../scripts/ui/nixos_status.sh).
- **custom/vpn**: Shows VPN connection status. Uses
  [`vpn_status.sh`](../scripts/ui/vpn_status.sh) and
  [`vpn_menu.sh`](../scripts/ui/vpn_menu.sh).
- **custom/network**: Displays network connection status (Wi-Fi or Ethernet).
  Uses [`network_status.sh`](../scripts/ui/network_status.sh) and
  [`network_menu.sh`](../scripts/ui/network_menu.sh).
- **clock**: Displays current time and date.
