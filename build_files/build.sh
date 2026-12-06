#!/bin/bash

set -ouex pipefail

/ctx/10-nvidia.sh
/ctx/20-packages.sh

# Done after installing packages so systemd service config files aren't
# overwritten by package installs.
cp -avf "/ctx/system_files"/. /

/ctx/30-fonts.sh
/ctx/40-system.sh
/ctx/90-initramfs.sh
