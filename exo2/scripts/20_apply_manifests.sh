#!/usr/bin/env bash
set -euo pipefail
echo "[apps] appliquer les manifestes"
# Utilise le kubeconfig local de k3s (sudo kubectl)
sudo kubectl apply -f /vagrant/scripts/30_apply_apps.yaml
echo "[apps] done"
sudo kubectl get pods,svc,ing -n web -o wide || true
