#!/usr/bin/env bash
set -euo pipefail

echo "[swap] Désactiver le swap"
sudo swapoff -a || true

echo "[swap] Rendre persistant la désactivation"

if [ -f /etc/fstab ]; then
  sudo cp /etc/fstab /etc/fstab.bak || true
  sudo sed -ri 's/^\s*([^#]\S+)\s+\S+\s+swap\s+.*$/#\0/' /etc/fstab || true
fi

echo "[swap] state:"
swapon --show || true
free -h || true
