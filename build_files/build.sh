#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

/ctx/10-nvidia.sh
/ctx/20-packages.sh
/ctx/30-fonts.sh
/ctx/40-system.sh
/ctx/90-initramfs.sh
