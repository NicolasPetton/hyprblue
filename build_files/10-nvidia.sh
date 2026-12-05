#!/bin/bash

set -ouex pipefail

# IMAGE_NAME=base instead of silverblue: don't install supergfxctl.
IMAGE_NAME=base /tmp/akmods-rpms/ublue-os/nvidia-install.sh

# Match the current setup: no persistence daemon, Dynamic Boost on.
systemctl disable nvidia-persistenced.service
systemctl enable nvidia-powerd.service
