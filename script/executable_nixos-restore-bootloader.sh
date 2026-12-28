#!/usr/bin/env bash
set -euo pipefail

echo "=== Rebuilding NixOS systemd-boot entries from latest system profile ==="
sudo NIXOS_INSTALL_BOOTLOADER=1 /nix/var/nix/profiles/system/bin/switch-to-configuration boot

echo ""
echo "=== Verifying /boot/loader files ==="
ls -lh /boot/loader/loader.conf /boot/loader/entries/

echo ""
echo "=== Verifying UEFI Boot Order (Linux Boot Manager should be first) ==="
efibootmgr | head -n 5

echo ""
echo "Done. Your NixOS boot entries have been restored."
