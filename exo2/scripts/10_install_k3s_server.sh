#!/usr/bin/env bash
set -euo pipefail
echo "[k3s] installer prérequis"
sudo apt-get update -y
sudo apt-get install -y curl

if systemctl is-active --quiet k3s; then
  echo "[k3s] deja installé"
else
  echo "[k3s] installation du serveur"
  curl -sfL https://get.k3s.io | sh -
fi

echo "[k3s] attend api et node"
for i in {1..60}; do
  if sudo kubectl get nodes >/dev/null 2>&1; then break; fi
  sleep 2
done
sudo kubectl get nodes -o wide || true

# Export kubeconfig et token dans /vagrant (dossier partagé)
echo "[k3s] exporter kubeconfig et le token à /vagrant"
sudo cp /etc/rancher/k3s/k3s.yaml /vagrant/kubeconfig
sudo chown vagrant:vagrant /vagrant/kubeconfig || true
sudo cat /var/lib/rancher/k3s/server/node-token > /vagrant/node-token
sudo chown vagrant:vagrant /vagrant/node-token || true