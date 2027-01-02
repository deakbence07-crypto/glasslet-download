#!/bin/bash
# Packs the app into a disk image: one small window where it is dragged into Applications.
# Usage: dmg.sh <Glasslet.app> <output.dmg>
set -eu
HERE=$(cd "$(dirname "$0")" && pwd) WORK=$(mktemp -d)
swiftc "$HERE/background.swift" -o "$WORK/background" 2> /dev/null
"$WORK/background" 1 "$WORK/back.png"; "$WORK/background" 2 "$WORK/back@2x.png"
tiffutil -cathidpicheck "$WORK/back.png" "$WORK/back@2x.png" -out "$WORK/back.tiff" > /dev/null 2>&1
python3 -m venv "$WORK/python"
"$WORK/python/bin/pip" -q install dmgbuild==1.6.5 > /dev/null 2>&1
cat > "$WORK/settings.py" <<P
app = defines['app']
files = [app]
symlinks = {'Applications': '/Applications'}
icon = app + '/Contents/Resources/AppIcon.icns'
import os
if not os.path.exists(icon): del icon
background = defines['back']
format = 'UDZO'
window_rect = ((240, 200), (640, 400))
default_view = 'icon-view'
show_status_bar = show_tab_view = show_toolbar = show_pathbar = show_sidebar = False
icon_size = 112
text_size = 13
icon_locations = {'Glasslet.app': (170, 210), 'Applications': (470, 210)}
hide_extensions = ['Glasslet.app']
P
rm -f "$2"
"$WORK/python/bin/dmgbuild" -s "$WORK/settings.py" -D app="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")" -D back="$WORK/back.tiff" Glasslet "$2" > "$WORK/log" 2>&1 || { tail -5 "$WORK/log"; exit 1; }
rm -rf "$WORK"
