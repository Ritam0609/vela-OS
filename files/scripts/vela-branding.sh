#!/usr/bin/env bash
set -oue pipefail

# 1. OS Branding
sed -i 's/^NAME=.*/NAME="Vela OS"/' /usr/lib/os-release
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="Vela OS 0.4"/' /usr/lib/os-release
sed -i 's/^VERSION=.*/VERSION="0.4"/' /usr/lib/os-release

# 2. Replace the Plymouth power-on boot logo with your Vela OS logo
if [ -f /usr/share/pixmaps/vela-logo.jpg ]; then
  magick /usr/share/pixmaps/vela-logo.jpg -resize 420x /usr/share/plymouth/themes/spinner/watermark.png
  cp /usr/share/plymouth/themes/spinner/watermark.png /usr/share/plymouth/themes/bgrt/watermark.png || true
  plymouth-set-default-theme spinner || true
fi
