#!/usr/bin/env bash
set -euo pipefail

# Variables
REPO_RAW_BASE="https://raw.githubusercontent.com/Joshua0369/Artix-dotfiles/main/config/dwl"
BUILD_DIR="$HOME/.local/src"
BIN_DIR="$HOME/.local/bin"
ZSHRC="$HOME/.zshrc"

echo "==> Installing build dependencies (Artix/Arch)..."
# Adjust wlroots package name if your repo uses versioned wlroots (e.g., wlroots0.19)
sudo pacman -S --needed --noconfirm \
    base-devel git meson ninja pkgconf \
    wayland wayland-protocols wlroots \
    libinput libxkbcommon pixman fcft \
    xorg-xwayland libxcb xcb-util-wm \
    curl

# Ensure target directories exist
mkdir -p "$BUILD_DIR" "$BIN_DIR"

echo "==> Building and installing wmenu..."
cd "$BUILD_DIR"
rm -rf wmenu
git clone https://codeberg.org/adnano/wmenu.git
cd wmenu
meson setup build
ninja -C build
sudo ninja -C build install

echo "==> Cloning latest dwl..."
cd "$BUILD_DIR"
rm -rf dwl
git clone https://codeberg.org/dwl/dwl.git
cd dwl

echo "==> Fetching custom config.h..."
curl -fL "$REPO_RAW_BASE/config.h" -o config.h

echo "==> Enabling XWayland support in config.mk..."
sed -i 's/^#XWAYLAND = -DXWAYLAND/XWAYLAND = -DXWAYLAND/' config.mk
sed -i 's/^#XLIBS = xcb xcb-icccm/XLIBS = xcb xcb-icccm/' config.mk

echo "==> Compiling and installing dwl..."
make clean
make
sudo make install

echo "==> Downloading helper scripts..."
curl -fL "$REPO_RAW_BASE/multi4windowsautoclicker.sh" -o "$HOME/multi4windowsautoclicker.sh"
curl -fL "$REPO_RAW_BASE/change-brightness.sh" -o "$BIN_DIR/change-brightness.sh"
curl -fL "$REPO_RAW_BASE/change-volume.sh" -o "$BIN_DIR/change-volume.sh"

chmod +x "$HOME/multi4windowsautoclicker.sh" \
         "$BIN_DIR/change-brightness.sh" \
         "$BIN_DIR/change-volume.sh"

echo "==> Ensuring ~/.local/bin is in ~/.zshrc PATH..."
touch "$ZSHRC"
if ! grep -Fq 'export PATH="$HOME/.local/bin:$PATH"' "$ZSHRC"; then
    printf '\nexport PATH="$HOME/.local/bin:$PATH"\n' >> "$ZSHRC"
fi

echo "==> Done! Log out and back in."
