#!/usr/bin/env bash
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
d="$PWD/.demo"
export KUBECONFIG="$d/config" KIND_EXPERIMENTAL_PROVIDER=docker
node=kcdemo-control-plane
node_id() { docker inspect --format '{{.Id}}' "$node" 2>/dev/null || true; }
owned() {
  [[ -s "$d/id" && "$(cat "$d/id")" == "$(node_id)" ]] ||
    { echo "Refusing to touch an unrecognized cluster"; exit 1; }
}
forward() {
  kubectl -n identity port-forward --address 127.0.0.1 service/sso 8443:443 >"$d/forward.log" 2>&1 &
  pid=$!
  trap 'kill "$pid" 2>/dev/null || true; wait "$pid" || true' EXIT
  for _ in {1..30}; do
    kill -0 "$pid" || { echo "Port forward failed. Check port 8443."; exit 1; }
    if curl --noproxy '*' -fs --cacert "$d/tls.crt" --max-time 3 https://127.0.0.1:8443/realms/master >/dev/null; then return; fi
    sleep 1
  done
  echo "TLS readiness failed"
  exit 1
}
case "$1" in
demo-clean)
  [[ -d "$d" ]] || exit 0
  owned
  kind delete cluster --name kcdemo
  [[ -z "$(node_id)" ]]
  rm -rf "$d"
  echo "Removed kcdemo and local credentials"
  ;;
demo-test)
  owned
  forward
  python3 examples/kind/login.py
  ;;
demo)
  for tool in docker kubectl kind terraform helm python3 openssl curl; do command -v "$tool" >/dev/null || { echo "Missing $tool"; exit 1; }; done
  clusters=$(kind get clusters)
  [[ -z "$clusters" && -z "$(node_id)" ]] || { echo "A kind cluster exists. Use an isolated Docker host."; exit 1; }
  mkdir "$d"
  trap '[[ -s "$d/id" ]] || rmdir "$d" 2>/dev/null || true' EXIT
  kind create cluster --name kcdemo --image kindest/node:v1.37.0@sha256:a1ed56cfb0e7b93589bdf97c8cd566405a265939e3620fc4f5de89adff580ae5 --wait 120s
  node_id >"$d/id"
  owned
  kubectl create namespace identity
  openssl req -x509 -newkey rsa:2048 -nodes -days 2 -subj /CN=localhost -addext subjectAltName=IP:127.0.0.1 -keyout "$d/tls.key" -out "$d/tls.crt" 2>/dev/null
  kubectl -n identity create secret tls sso-tls --key="$d/tls.key" --cert="$d/tls.crt"
  for key in db admin user; do openssl rand -hex 24 | tr -d '\n' >"$d/$key"; done
  kubectl -n identity create secret generic sso-credentials --from-file=db="$d/db" --from-file=admin="$d/admin"
  helm install sso charts/sso -n identity -f examples/kind/values.yaml
  kubectl -n identity rollout status deployment/db --timeout=300s
  kubectl -n identity rollout status deployment/sso --timeout=420s
  forward
  cp terraform/identity/{*.tf,.terraform.lock.hcl} "$d/"
  export KEYCLOAK_USER=bootstrap KEYCLOAK_PASSWORD="$(cat "$d/admin")" KEYCLOAK_CLIENT_ID=admin-cli
  export TF_VAR_demo_password="$(cat "$d/user")" TF_VAR_url=https://127.0.0.1:8443
  export TF_VAR_ca_file="$d/tls.crt"
  terraform -chdir="$d" init -input=false -lockfile=readonly -no-color
  terraform -chdir="$d" apply -input=false -auto-approve -no-color >"$d/apply.log"
  echo "Realm, OIDC client, group, role and test user provisioned"
  ;;
*) exit 2 ;;
esac
