#!/usr/bin/env bash
set -euo pipefail
echo "[swap] disable now"
sudo swapoff -a || true
echo "[swap] persist disable in /etc/fstab"
if [ -f /etc/fstab ]; then
  sudo cp /etc/fstab /etc/fstab.bak || true
  sudo sed -ri 's/^\s*([^#]\S+)\s+\S+\s+swap\s+.*$/#\0/' /etc/fstab || true
fi
echo "[swap] status:"
swapon --show || true
