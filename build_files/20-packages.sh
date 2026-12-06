#!/bin/bash

set -ouex pipefail

dnf5 -y copr enable lionheartp/Hyprland

HYPRLAND_PKGS=(
    hyprland
    hyprland-devel
    hyprland-guiutils
    xdg-desktop-portal-hyprland
    hyprshutdown
    hyprpicker
    kitty
)
dnf5 -y install "${HYPRLAND_PKGS[@]}"
dnf5 -y copr disable lionheartp/Hyprland

dnf5 -y install --nogpgcheck \
    --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' \
    terra-release
dnf5 -y install --enablerepo=terra noctalia-greeter
dnf5 config-manager setopt 'terra*.enabled=0'

# Android connect
dnf5 -y copr enable zeno/scrcpy
ANDROIDCONNECT_PKGS=(
    kdeconnectd
    fuse-sshfs
    scrcpy
    android-tools
)

dnf5 -y install "${ANDROIDCONNECT_PKGS[@]}"
dnf5 -y install \
    /tmp/akmods-common/common/v4l2loopback-*.rpm \
    /tmp/akmods-common/kmods/kmod-v4l2loopback-*.rpm

dnf5 -y copr disable zeno/scrcpy

DESKTOP_PKGS=(
    noctalia
    greetd
    oo7-daemon
    pam_oo7
    udiskie
    pavucontrol
    NetworkManager-tui
    brightnessctl
    ddcutil
    tuned-ppd
    grim
    slurp
    xdg-user-dirs
)

SYSTEM_PKGS=(
    emacs
    git
    git-lfs
    ripgrep
    make
    pass
    pass-otp
    syncthing
    btrbk
    fuse-libs
    samba
    powertop
    podman-compose
)

GAMING_PKGS=(
    steam # negativo17 fedora-multimedia
    steam-devices
)

VIRT_PKGS=(
    libvirt
    qemu-kvm
    virt-manager
    virt-install
    virt-viewer
    freerdp
)

dnf5 -y install \
    "${DESKTOP_PKGS[@]}" \
    "${SYSTEM_PKGS[@]}" \
    "${GAMING_PKGS[@]}" \
    "${VIRT_PKGS[@]}"

KANATA_VERSION=1.11.0
KANATA_ZIP_SHA256=d9f634afb4c7f078cc2aacf3998fd65b432d4d83296cc48a89f941525459b4e2

curl -fsSL -o /tmp/kanata.zip \
    "https://github.com/jtroo/kanata/releases/download/v${KANATA_VERSION}/linux-binaries-x64.zip"
echo "${KANATA_ZIP_SHA256}  /tmp/kanata.zip" | sha256sum -c -
unzip -o /tmp/kanata.zip kanata_linux_x64 -d /tmp/kanata
install -m 0755 /tmp/kanata/kanata_linux_x64 /usr/bin/kanata
rm -rf /tmp/kanata /tmp/kanata.zip
