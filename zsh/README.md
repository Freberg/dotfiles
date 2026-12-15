# Zsh Configuration

This document outlines the Zsh setup, focusing on FZF (Fuzzy Finder)
customizations, including keybindings and enhanced completion functions.

The Zsh plugins are managed via Home Manager (see `flake/home-manager/`),
replacing the previous sheldon-based setup.

## FZF Keybindings and Previews

FZF is integrated with several keybindings to provide fuzzy search capabilities
with live previews (configured in [`shell/fzf/fzf.sh`](../shell/fzf/fzf.sh)):

- **`CTRL-T` (File/Directory Selection)**: Launches FZF to select files or
  directories, with a preview of the selected item (`fzf-preview.sh`).
- **`ALT-C` (Directory Selection)**: Similar to `CTRL-T`, but specifically for
  selecting directories, also with a live preview.
- **`CTRL-R` (History Search)**: FZF history search, configured to show event
  numbers, dates, and remove duplicates.

## Custom FZF Completion Functions

The completion functions in [`shell/fzf/`](../shell/fzf/) enhance FZF's
behavior for specific commands, often including interactive previews. The
supported commands are:

- **`kubectl`**: Kubernetes resource selection with detailed previews.
- **`gradle`**: Gradle task selection.
- **`mvn`**: Maven goal/artifact selection (also aliased for `mvnd` and
  `mvnw`).
- **`systemctl`**: Systemd unit selection with previews (also aliased for
  `journalctl`).
- **`docker`**: Docker commands (images and containers) with detailed previews.
- **`git`**: Git command completions (e.g., branches for checkout/diff) with
  commit log previews.
- **`glab`**: GitLab CLI commands (e.g., merge requests) with MR previews.
- **`ps`**: Process selection with detailed process information previews.
- **`kill`**: Process selection for killing processes.
- **`ssh`**: SSH host completions.
- **`ollama`**: Ollama model selection with previews.
- **`zoxide`**: Directory jumps (also aliased as `z`).

In addition, `export`/`unset` completions preview environment variables (via
`bat`).

The completion functions work in both Zsh and Bash, with a shared normalization
layer so the same functions behave consistently across shells.
