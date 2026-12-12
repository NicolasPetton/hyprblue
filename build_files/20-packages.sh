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

# shellcheck disable=SC2016
dnf5 -y install --nogpgcheck \
    --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' \
    terra-release
dnf5 -y install --enablerepo=terra noctalia-greeter
dnf5 config-manager setopt 'terra*.enabled=0'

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
    mpd
    mpc
    mpdris2
    tuned-ppd
    grim
    slurp
    xdg-user-dirs
    wl-mirror
)

SYSTEM_PKGS=(
    emacs
    gvfs # For Tramp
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
    ncdu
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
