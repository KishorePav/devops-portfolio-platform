#!/usr/bin/env sh
set -eu

cluster_name="portfolio"
image="portfolio-api:local"

command -v kind >/dev/null 2>&1 || { echo "kind is required"; exit 1; }
command -v docker >/dev/null 2>&1 || { echo "docker is required"; exit 1; }
command -v helm >/dev/null 2>&1 || { echo "helm is required"; exit 1; }

kind get clusters | grep -qx "$cluster_name" || kind create cluster --name "$cluster_name"
docker build -t "$image" .
kind load docker-image "$image" --name "$cluster_name"
helm upgrade --install portfolio deploy/helm/portfolio-api \
  --namespace portfolio --create-namespace \
  --set image.repository=portfolio-api \
  --set image.tag=local \
  --set image.pullPolicy=IfNotPresent \
  --set autoscaling.enabled=false \
  --atomic --timeout 3m
kubectl rollout status deployment/portfolio-portfolio-api --namespace portfolio --timeout=3m
kubectl get pods,service --namespace portfolio

