#!/bin/bash
# Packs the app into a disk image: one small window where it is dragged into Applications.
# Usage: dmg.sh <Glasslet.app> <output.dmg>
set -eu
WORK=$(mktemp -d)
python3 -m venv "$WORK/python"
"$WORK/python/bin/pip" -q install dmgbuild==1.6.5 > /dev/null 2>&1
cat > "$WORK/settings.py" <<P
app = defines['app']
files = [app]
symlinks = {'Applications': '/Applications'}
icon = app + '/Contents/Resources/AppIcon.icns'
import os
if not os.path.exists(icon): del icon
format = 'UDZO'
window_rect = ((240, 200), (600, 340))
default_view = 'icon-view'
show_status_bar = show_tab_view = show_toolbar = show_pathbar = show_sidebar = False
icon_size = 128
text_size = 13
icon_locations = {'Glasslet.app': (160, 145), 'Applications': (440, 145)}
hide_extensions = ['Glasslet.app']
P
rm -f "$2"
"$WORK/python/bin/dmgbuild" -s "$WORK/settings.py" -D app="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")" Glasslet "$2" > "$WORK/log" 2>&1 || { tail -5 "$WORK/log"; exit 1; }
rm -rf "$WORK"
