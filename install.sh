#!/usr/bin/env bash
set -euo pipefail

echo "=== Arch Lean Gaming Installer ==="

sudo pacman -Syu

sudo pacman -S --needed \
  plasma-desktop sddm konsole dolphin ark spectacle kate kdeconnect \
  networkmanager bluez bluez-utils \
  pipewire pipewire-pulse pipewire-alsa wireplumber \
  mesa vulkan-radeon lib32-mesa lib32-vulkan-radeon \
  steam mangohud gamemode lib32-gamemode gamescope \
  flatpak bazaar lact openrgb \
  git curl wget nano base-devel fastfetch btop

sudo systemctl enable NetworkManager
sudo systemctl enable bluetooth
sudo systemctl enable sddm
sudo systemctl enable --now lactd || true

flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

sudo mkdir -p /etc/NetworkManager/conf.d
sudo tee /etc/NetworkManager/conf.d/wifi-powersave.conf >/dev/null <<EOF
[connection]
wifi.powersave = 2
EOF

echo "Done. Reboot with: sudo reboot"
