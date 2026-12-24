"""Validate the custom resources excluded from kubeconform's built-in catalog."""
import sys
import urllib.request

import jsonschema
import yaml

sources = {
    "Certificate": "https://github.com/cert-manager/cert-manager/releases/download/v1.22.0/cert-manager.crds.yaml",
    "IngressRouteTCP": "https://raw.githubusercontent.com/traefik/traefik/v3.8.3/docs/content/reference/dynamic-configuration/kubernetes-crd-definition-v1.yml",
}
resources = list(yaml.safe_load_all(sys.stdin))
for kind, url in sources.items():
    with urllib.request.urlopen(url, timeout=30) as response:
        crds = yaml.safe_load_all(response.read())
    spec = next(c["spec"] for c in crds if c and c["spec"]["names"]["kind"] == kind)
    resource, = (r for r in resources if r and r["kind"] == kind)
    version = next(v for v in spec["versions"] if v["served"] and
                   spec["group"] + "/" + v["name"] == resource["apiVersion"])
    jsonschema.Draft4Validator(version["schema"]["openAPIV3Schema"]).validate(resource)
    print("Schema OK:", kind)
