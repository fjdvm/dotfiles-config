#!/bin/bash
# i3 WM Setup - Package Installation Script
# Run this with: sudo bash ~/.config/i3/install.sh

set -e

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║  i3 Window Manager - Package Installation                    ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

echo "→ Updating package lists..."
apt update

echo ""
echo "→ Installing core packages..."
apt install -y \
    i3-wm \
    i3status \
    i3lock \
    rofi \
    picom \
    dunst \
    feh \
    flameshot \
    brightnessctl \
    pulseaudio-utils \
    scrot \
    imagemagick \
    lightdm \
    lightdm-gtk-greeter \
    lightdm-gtk-greeter-settings \
    network-manager-gnome \
    dex \
    xss-lock \
    policykit-1-gnome

echo ""
echo "→ Setting lightdm as default display manager..."
dpkg-reconfigure lightdm

echo ""
echo "═══════════════════════════════════════════════════════════════"
echo "  ✓ All packages installed!"
echo "  ✓ lightdm set as display manager"
echo ""
echo "  Next steps:"
echo "  1. Press Alt+Shift+r to reload i3 config"
echo "  2. Reboot to start using lightdm"
echo "═══════════════════════════════════════════════════════════════"
