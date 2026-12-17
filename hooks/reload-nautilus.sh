#!/usr/bin/env bash
# Reload Nautilus after Noctalia writes a new palette.
#
# Nautilus only reads user GTK CSS when its process starts. GTK does reload
# its user stylesheet when the desktop color scheme changes, so flip the
# scheme in one quick step and put the previous value back. Both writes happen
# back-to-back, so GTK usually coalesces them and the light theme is never
# painted.
#
# The script is a no-op when Nautilus is not running: a fresh Nautilus will
# read the new CSS on startup anyway.

set -uo pipefail

command -v gsettings >/dev/null 2>&1 || exit 0
pgrep -x nautilus >/dev/null 2>&1 || exit 0

current="$(gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null | tr -d "'")"
[ -n "$current" ] || current="prefer-dark"

if [ "$current" = "prefer-dark" ]; then
    alternate="prefer-light"
else
    alternate="prefer-dark"
fi

gsettings set org.gnome.desktop.interface color-scheme "$alternate" 2>/dev/null || exit 0

# Do not fight Noctalia (or the user) if the value changed again while we
# were reloading Nautilus. Otherwise restore exactly what was there before.
now="$(gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null | tr -d "'")"
if [ "$now" = "$alternate" ]; then
    gsettings set org.gnome.desktop.interface color-scheme "$current" 2>/dev/null || true
fi
