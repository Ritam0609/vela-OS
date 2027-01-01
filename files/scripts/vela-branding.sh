#!/usr/bin/env bash
set -oue pipefail

# Rename the OS everywhere (keep ID/VERSION_ID so Fedora updates keep working)
sed -i 's/^NAME=.*/NAME="Vela OS"/' /usr/lib/os-release
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="Vela OS 0.2"/' /usr/lib/os-release
sed -i 's/^VERSION=.*/VERSION="0.2"/' /usr/lib/os-release
