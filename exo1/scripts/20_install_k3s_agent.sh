#!/usr/bin/env bash
set -euo pipefail

K3S_SERVER_URL=${K3S_SERVER_URL:-"https://192.168.56.110:6443"}
TOKEN_FILE="/vagrant/node-token"

echo "[k3s-agent] Installation des prérequis"
sudo apt-get update -y
sudo apt-get install -y curl

if [ ! -f "$TOKEN_FILE" ]; then
  echo "[k3s-agent] ERROR: token not found at $TOKEN_FILE"
  echo "Lancement de la VM serveur pour générer /vagrant/node-token,"
  echo "puis reprovisionner cet agent."
  exit 1
fi

K3S_TOKEN=$(cat "$TOKEN_FILE")

if systemctl is-active --quiet k3s-agent; then
  echo "[k3s-agent] agent fonctionne, rattache à $K3S_SERVER_URL"
else
  echo "[k3s-agent] installation de k3s agent"
  curl -sfL https://get.k3s.io | K3S_URL="$K3S_SERVER_URL" K3S_TOKEN="$K3S_TOKEN" sh -
fi

echo "[k3s-agent] status:"
sudo systemctl status k3s-agent --no-pager || true
