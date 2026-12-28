#!/bin/bash

set -ouex pipefail

# nvidia-install.sh pulls in the latest i686 mesa, which conflicts with the base
# image's x86_64 mesa whenever that one is older. Bring it up to date first.
dnf5 -y upgrade 'mesa-*'

# IMAGE_NAME=base instead of silverblue: don't install supergfxctl.
IMAGE_NAME=base /tmp/akmods-rpms/ublue-os/nvidia-install.sh

# Match the current setup: no persistence daemon, Dynamic Boost on.
systemctl disable nvidia-persistenced.service
systemctl enable nvidia-powerd.service
