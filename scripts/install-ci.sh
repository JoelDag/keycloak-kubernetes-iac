#!/usr/bin/env bash
# Linux amd64. Keep CI tools outside the checkout.
set -euo pipefail
bin="$RUNNER_TEMP/sso-bin"
mkdir -p "$bin"
while read -r sum name url; do
  curl -fsSL --retry 3 "$url" -o "$bin/$name"
  echo "$sum  $bin/$name" | sha256sum -c -
done <scripts/tools.lock
(
  cd "$bin"
  tar xzf gl.tgz gitleaks
  tar xzf kc.tgz kubeconform
  tar xzf helm.tgz --strip-components=1 linux-amd64/helm
  unzip -qo tf.zip terraform
  chmod +x kind kubectl
)
echo "$bin" >>"$GITHUB_PATH"
python -m pip install -r scripts/requirements.txt
ansible-galaxy collection install -r ansible/requirements.yml -p .ansible/collections
