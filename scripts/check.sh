#!/usr/bin/env bash
set -euo pipefail
gitleaks git --log-opts=--all --redact=100 --no-banner
terraform fmt -check -recursive
for root in examples/openstack terraform/{platform,identity}; do
  terraform -chdir="$root" init -input=false -backend=false -lockfile=readonly
  terraform -chdir="$root" validate
done
git ls-files -z '*.yaml' '*.yml' ':!charts/sso/templates/*' | xargs -0 yamllint -d '{extends: relaxed, rules: {line-length: disable}}'
ansible-playbook -i ansible/inventory.ini.example ansible/site.yml --syntax-check
ansible-lint --offline -q ansible
edge=(--set hostname=sso.example.org,database.host=db.example.org,issuer=internal)
helm lint charts/sso "${edge[@]}"
helm template sso charts/sso "${edge[@]}" | kubeconform -strict -summary -skip Certificate,IngressRouteTCP
helm template sso charts/sso "${edge[@]}" | python3 scripts/crds.py
helm lint charts/sso -f examples/kind/values.yaml
helm template sso charts/sso -f examples/kind/values.yaml | kubeconform -strict -summary
