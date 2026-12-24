# OpenStack pilot boundary

Static checks only. The original pilot used Ansible for VM creation, Calico and an nginx host. This example uses Terraform for two dedicated VMs and Ansible for a single K3s node with bundled Traefik and a separate PostgreSQL node.

Use a sandbox project with quotas, a verified Ubuntu 24.04 amd64 image, SSH key pair, routed private network, stable private addressing and preapproved security groups. Allow SSH only from administrators, TCP 443 to the cluster from approved clients, and TCP 5432 to the database only from the cluster node. Provide restricted registry, DNS, NTP and update access. Do not assign public addresses by default.

1. Supply scoped OpenStack credentials through the operator environment or OS_CLOUD. In this folder copy terraform.tfvars.example to terraform.tfvars, substitute IDs and names, configure protected state and run `terraform init`, `terraform plan` and `terraform apply` after review. Instance deletion is guarded. Confirm volume durability and backups before storing data.
2. Use the private address outputs in the [deployment runbook](../../docs/deploy.md). Verify SSH fingerprints independently.
3. Have the controller owner configure [Keystone federation](https://docs.openstack.org/keystone/latest/admin/federation/configure_federation.html) and Horizon WebSSO manually. Register the exact OIDC callback in the realm client. Configure the relying party with the confidential client secret, issuer, discovery and trusted CA. Use the stable issuer and subject as identity keys. Map only an approved entitlement to a scoped project role using [Keystone mapping rules](https://docs.openstack.org/keystone/latest/admin/federation/mapping_combinations.html).
4. Confirm which claims the relying party forwards. The demo checks realm_access.roles in an access token. Add an explicit mapper for the claim and token type consumed by the controller if needed. Never infer authorization from a successful sign-in alone. Test first login, repeat login, wrong project, missing role and removal of access before enabling the route.

Controller edits and automatic project assignment are outside these modules. The original untested playground deletion script is excluded. For teardown, inventory resources by ID, preserve required data, review the lifecycle guard and obtain a scoped destruction plan.
