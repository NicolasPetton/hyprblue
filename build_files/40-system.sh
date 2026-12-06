#!/bin/bash

set -ouex pipefail

### Services
systemctl enable greetd.service
systemctl enable kanata.service
systemctl enable btrbk.timer
systemctl enable smb.service nmb.service
systemctl enable libvirtd.service

systemctl --global enable oo7-daemon.service

firewall-offline-cmd --zone=public --remove-service-from-zone=ssh
firewall-offline-cmd --zone=home --add-service=syncthing --add-service=samba

# LocalSend
firewall-offline-cmd --zone=home --add-port=53317/tcp --add-port=53317/udp
# Jellyfin
firewall-offline-cmd --zone=home --add-port=8096/tcp --add-port=7359/udp
# KDE Connect
firewall-offline-cmd --zone=home --add-service=kdeconnect
