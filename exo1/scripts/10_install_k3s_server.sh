#!/usr/bin/env bash
set -euo pipefail

echo "[k3s-server] Instaler les prérequis"
sudo apt-get update -y
sudo apt-get install -y curl

if systemctl is-active --quiet k3s; then
  echo "[k3s-server] already running, skipping install."
else
  echo "[k3s-server] Installation de k3s"
  curl -sfL https://get.k3s.io | sh -
fi

echo "[k3s-server] Préparation du serveur"
# Attendre que kubectl soit dispo et que le node passe Ready
for i in {1..30}; do
  if sudo kubectl get nodes >/dev/null 2>&1; then
    break
  fi
  sleep 2
done
sudo kubectl get nodes -o wide || true

echo "[k3s-server] exporting node-token to /vagrant..."
# /vagrant = dossier partagé (racine du projet)
sudo cat /var/lib/rancher/k3s/server/node-token | sudo tee /vagrant/node-token >/dev/null
sudo chown vagrant:vagrant /vagrant/node-token || true
echo "[k3s-server] done."
