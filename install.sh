#!/bin/bash
set -e

echo "=== ASUS UX3405MA Arch + Hyprland installer ==="

if [[ $EUID -ne 0 ]]; then
  echo "Запусти так: sudo ./install.sh"
  exit 1
fi

echo "[1/6] Обновление системы"
pacman -Syu --noconfirm

echo "[2/6] Intel GPU (Meteor Lake / Arc)"
pacman -S --needed --noconfirm \
mesa libva intel-media-driver vulkan-intel \
libva-utils vulkan-tools

echo "[3/6] Звук (PipeWire)"
pacman -S --needed --noconfirm \
pipewire pipewire-alsa pipewire-pulse wireplumber

echo "[4/6] ASUS ACPI / питание"
pacman -S --needed --noconfirm \
asusctl power-profiles-daemon

systemctl enable --now asusctl power-profiles-daemon

echo "[5/6] Hyprland зависимости"
pacman -S --needed --noconfirm \
wayland wayland-protocols xdg-desktop-portal-hyprland \
qt5-wayland qt6-wayland \
wl-clipboard grim slurp seatd

systemctl enable --now seatd

echo "[6/6] База"
pacman -S --needed --noconfirm \
brightnessctl networkmanager bluez bluez-utils

systemctl enable --now NetworkManager bluetooth

echo "=== ГОТОВО ==="
echo "Перезагрузи систему и продолжим"
