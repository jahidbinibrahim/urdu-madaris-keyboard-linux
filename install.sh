#!/bin/bash
set -e

echo "Installing Urdu Madaris Keyboard..."

# Check required commands
for cmd in python3 gsettings; do
    command -v "$cmd" >/dev/null || {
        echo "Missing command: $cmd"
        exit 1
    }
done

# Install XKB layout
sudo install -D -m 644 \
    xkb/symbols/ur_madaris \
    /usr/share/X11/xkb/symbols/ur_madaris

# Register layout in evdev.xml, if not already registered
sudo python3 - <<'PY'
from pathlib import Path
import xml.etree.ElementTree as ET

p = Path("/usr/share/X11/xkb/rules/evdev.xml")
s = p.read_text()

if "<name>ur_madaris</name>" not in s:
    entry = """
    <layout>
      <configItem>
        <name>ur_madaris</name>
        <shortDescription>ur</shortDescription>
        <description>Urdu (Madaris)</description>
        <languageList>
          <iso639Id>urd</iso639Id>
        </languageList>
      </configItem>
      <variantList>
        <variant>
          <configItem>
            <name>madaris</name>
            <description>Urdu (Madaris)</description>
          </configItem>
        </variant>
      </variantList>
    </layout>
"""
    if "</layoutList>" not in s:
        raise SystemExit("ERROR: layoutList not found in evdev.xml")

    backup = p.with_suffix(".xml.backup")
    if not backup.exists():
        backup.write_text(s)

    updated = s.replace("</layoutList>", entry + "\n  </layoutList>", 1)

    # Validate before saving
    ET.fromstring(updated)
    p.write_text(updated)

print("XKB layout registration verified.")
PY

# Add Urdu Madaris to the current user's input sources.
# Existing sources, such as Bangla, are preserved.
python3 - <<'PY'
import ast
import subprocess

schema = "org.gnome.desktop.input-sources"

def get(key):
    value = subprocess.check_output(
        ["gsettings", "get", schema, key], text=True
    ).strip()
    return ast.literal_eval(value)

sources = get("sources")
new_source = ("xkb", "ur_madaris+madaris")

if new_source not in sources:
    sources.append(new_source)

subprocess.run(
    ["gsettings", "set", schema, "sources", repr(sources)],
    check=True
)

options = get("xkb-options")
for option in ("grp:win_space_toggle", "lv3:ralt_switch"):
    if option not in options:
        options.append(option)

subprocess.run(
    ["gsettings", "set", schema, "xkb-options", repr(options)],
    check=True
)

print("Input sources and keyboard shortcuts configured.")
PY

echo
echo "Urdu Madaris Keyboard installation completed!"
echo "Please log out and log in again, or restart your computer."
echo "Use Super + Space to switch keyboard layouts."
echo "Use Right Alt for level-3 characters."
