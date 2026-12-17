# Noctalia configuration

Portable Noctalia configuration and template sources for the Arch Linux desktop.

## Layout

- `theme-apps.toml` — theme source and enabled template catalog.
- `templates/` — source templates for dircolors, Fastfetch, and Nautilus.
- `hooks/` — template post-hooks (Nautilus reload).
- `state/settings.toml` — portable Noctalia settings with wallpaper and palette pinning removed.
- `state/state.toml` — applied template IDs and wallpaper panel preferences.

## Dynamic wallpaper theming

The theme source is `wallpaper`, using the `m3-content` scheme. No wallpaper
image or generated palette is stored in this repository.

On a new machine:

1. Copy the configuration files to `~/.config/noctalia/`.
2. Copy `state/settings.toml` and `state/state.toml` to `~/.local/state/noctalia/`
   only if you want these defaults; do not overwrite existing local state.
3. Start Noctalia, select a wallpaper, and let it generate the palette for the
   current desktop.
4. Run `noctalia msg templates-apply` if you need to force regeneration.

Generated outputs such as `generated/dircolors`, GTK/Qt color files, Kitty and
Btop themes, Hyprland's `noctalia.lua`, Neovim's `matugen.lua`, OpenCode's
`matugen.json`, and Starship's palette file are intentionally not tracked here.

## Installation

Deploy from [`arch-linux-master`](https://github.com/eduaugusto42/arch-linux-master)
using `installation/deploy-configs.sh`.
