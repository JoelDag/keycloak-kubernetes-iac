# Client pilot runbook

Use fresh infrastructure. The historical snapshots contain redactions and obsolete settings. Never apply them or reuse old credentials. The steps below are statically checked where automated. Only the [kind path](../examples/kind/README.md) has been run end to end.

## 1. Prepare infrastructure

Bring a cluster and PostgreSQL, or use the [VM example](../examples/openstack/README.md). For dedicated VMs, confirm the cluster node uses its inventory IPv4 address for database traffic. Use a server certificate valid for the private database DNS name. Supply the certificate chain and unencrypted private key via protected local files. **The playbook replaces pg_hba.conf** on the dedicated database host.

From the checkout root install the Python packages in scripts/requirements.txt in a Python 3.13 environment. Copy ansible/inventory.ini.example to ansible/inventory.local.ini. Set private addresses, SSH user and absolute certificate paths. Use a trusted SSH agent and known hosts. Inject SSO_DB_PASSWORD (at least 32 random characters) via the environment. See [variable names](../credentials.env.example).

```sh
ansible-galaxy collection install -r ansible/requirements.yml -p .ansible/collections
ansible-playbook -i ansible/inventory.local.ini ansible/site.yml --syntax-check
ansible-playbook -i ansible/inventory.local.ini ansible/site.yml
```

Obtain an authorized kubeconfig outside Git. For K3s, protect the server's /etc/rancher/k3s/k3s.yaml as a root credential and use a secured SSH tunnel or an API address covered by its certificate. Verify context and node readiness. Require Traefik with TCP CRDs, websecure on 443, and the app.kubernetes.io/name=traefik pod label. Confirm traffic reaches those pods, policy enforcement works and DNS points to the ingress.

## 2. Establish trust and deploy

Use separate encrypted, access-controlled, versioned and locked Terraform state for each root. Local state can contain client credentials. Copy each terraform.tfvars.example to terraform.tfvars alongside it. Run `terraform init`, review `terraform plan` and use `terraform apply` separately in each root.

In terraform/platform set kubeconfig, hostname, issuer and database.host. Defaults use the identity namespace, kube-system ingress namespace, port 5432, keycloak database and user, and postgres-ca Secret. Override namespace, ingress_namespace or the database object fields port, name, user and caSecret for existing services.

- Require cert-manager and a Ready ClusterIssuer authorized for the hostname. To install cert-manager on a new cluster, set install_cert_manager=true and first run `terraform apply -target=helm_release.certificates` in this root. Have the PKI owner configure the issuer, then review a full plan. Leave the flag enabled if Terraform owns the installation.
- In the chosen namespace supply sso-credentials with key db matching the database password and postgres-ca with key ca.crt containing the trusted root. Use your secret manager. For first startup only, add an independent random admin key and set bootstrap=true. Keep the route restricted to administrators during setup.
- Apply platform. Check Certificate/sso readiness, the HTTPS chain, pod health and ingress restrictions. Keycloak terminates TLS. Ensure DNS resolves the database name inside the cluster and the database certificate matches it.
- Sign in as bootstrap. Create a permanent MFA-protected administrator and a narrowly scoped automation client. Verify access, delete the temporary account, set bootstrap=false, apply again and remove the admin key. Changing the Secret alone cannot reset an existing account.

## 3. Configure the realm

In terraform/identity supply the exact HTTPS origin, realm, client ID and exact callback URLs. Set ca_file to a PEM path for private trust. Use KEYCLOAK_CLIENT_ID and KEYCLOAK_CLIENT_SECRET for a master-realm service account authorized to create and manage the target realm. Protect state and avoid debug logging. Apply and securely transfer the generated confidential application secret to the relying party.

For SAML, verify metadata out of band. Populate saml in the example with the SSO endpoint, signing certificate and agreed attribute/value pair. Register the broker metadata from `/realms/<realm>/broker/upstream/endpoint/descriptor` with the IdP. Require signed assertions. Verify account linking and role removal in a test tenant. The mapper grants member directly. Local users can receive the same role via members. Complete the [acceptance exercises](adoption-guide.md).

## Component choices

- [Bitnami's catalog change](https://github.com/bitnami/containers/issues/83267) affects access to versioned images. The chart uses the [upstream Keycloak container](https://www.keycloak.org/server/containers) and pinned digests.
- [Ingress NGINX retirement](https://kubernetes.io/blog/2025/11/11/ingress-nginx-retirement/) motivated [K3s Traefik](https://docs.k3s.io/networking/networking-services) with TLS passthrough.
- [Keycloak adopted the Terraform provider](https://www.keycloak.org/2024/12/terraform-provider-adoption). This is a fresh keycloak/keycloak deployment. Existing state needs a separate migration review.
- [CentOS Stream 8 reached end of builds](https://blog.centos.org/2023/04/end-dates-are-coming-for-centos-stream-8-and-centos-linux-7/). The Ubuntu path uses a checksum-pinned K3s binary and avoids [legacy Kubernetes package repositories](https://kubernetes.io/blog/2023/08/31/legacy-package-repository-deprecation/).
