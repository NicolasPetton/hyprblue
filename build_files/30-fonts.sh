#!/bin/bash
# Default font set. Already in base-main: Noto Color Emoji + CJK, Adwaita
# Sans/Mono, Cantarell, Liberation Sans.

set -ouex pipefail

FONT_PKGS=(
    # Noto (fallback for most scripts)
    google-noto-sans-fonts
    google-noto-serif-fonts
    google-noto-sans-mono-vf-fonts
    # DejaVu
    dejavu-sans-fonts
    dejavu-serif-fonts
    dejavu-sans-mono-fonts
    # Office metric-compatible (Arial/Times/Courier, Calibri, Cambria)
    liberation-sans-fonts
    liberation-serif-fonts
    liberation-mono-fonts
    google-carlito-fonts
    google-crosextra-caladea-fonts
    # Documents
    sil-gentium-basic-fonts # "Gentium Basic"
    sil-gentium-basic-book-fonts # "Gentium Book Basic"
    # UI / coding
    abattis-cantarell-vf-fonts
    rsms-inter-vf-fonts # "Inter Variable": noctalia + greeter sync need it system-wide
    jetbrains-mono-fonts-all
    fira-code-fonts
)
dnf5 -y install "${FONT_PKGS[@]}"

### Fira Sans (all widths) + Fira Mono: not packaged in Fedora anymore.
# Fetched from google/fonts at a pinned commit.
GOOGLE_FONTS_COMMIT=4662aa00aa3cbe69de11428b65ead922c2ab9683
FIRA_DIRS=(firasans firasanscondensed firasansextracondensed firamono)

git clone --quiet --filter=blob:none --no-checkout --sparse \
    https://github.com/google/fonts.git /tmp/google-fonts
pushd /tmp/google-fonts
git sparse-checkout set "${FIRA_DIRS[@]/#/ofl/}"
git checkout --quiet "${GOOGLE_FONTS_COMMIT}"
popd

install -d -m 0755 /usr/share/fonts/fira
for dir in "${FIRA_DIRS[@]}"; do
    install -m 0644 /tmp/google-fonts/ofl/"${dir}"/*.ttf /usr/share/fonts/fira/
done
install -d -m 0755 /usr/share/licenses/fira-fonts
install -m 0644 /tmp/google-fonts/ofl/firasans/OFL.txt /usr/share/licenses/fira-fonts/OFL.txt
rm -rf /tmp/google-fonts

fc-cache -f
