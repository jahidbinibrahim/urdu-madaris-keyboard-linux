# Urdu Madaris Keyboard for Linux

A custom Urdu Madaris keyboard layout for Linux Mint and compatible
Linux distributions using XKB.

## Features

- Urdu Madaris keyboard layout
- English and Urdu switching
- Super + Space keyboard switching
- Right Alt for level-3 characters
- GNOME/Cinnamon input source integration

## Requirements

- Linux Mint Cinnamon (tested on Linux Mint 22.3)
- XKB
- Python 3
- gsettings
- sudo privileges

## Installation

Clone the repository:

    git clone YOUR_GITHUB_REPOSITORY_URL

Enter the project directory:

    cd urdu-madaris-keyboard-linux

Run:

    ./install.sh

Log out and log in again, or restart your computer.

## Keyboard Shortcuts

- Super + Space: Switch input sources
- Right Alt: Access level-3 characters


## Project Structure

    xkb/symbols/ur_madaris

The custom XKB keyboard layout.

    install.sh

Installs and registers the keyboard layout.

    uninstall.sh

Removes the keyboard layout and its input source.
