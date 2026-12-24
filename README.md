# Keycloak SSO on Kubernetes

Give people access with their existing identity and manage sign-in rules, groups and application access as reviewed code.

[![CI](https://github.com/JoelDag/keycloak-kubernetes-iac/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/JoelDag/keycloak-kubernetes-iac/actions/workflows/ci.yml)
[![MIT license](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

## From a manual queue to first sign-in

OpenStack accounts were created by hand. Getting access took up to about two weeks.

Based on an identity platform built for a German university and proven in a pilot on an identical copy of its production OpenStack environment. First access dropped from two weeks to a few seconds.

In that pilot, Keycloak brokered the existing Shibboleth identity. On first sign-in, OpenStack created the user and assigned a project and role. Production adoption is undocumented. The timing describes the original pilot.

## How it fits together

```mermaid
flowchart LR
  IdP["Existing identity provider"] -->|SAML| KC
  subgraph Kubernetes
    Edge["Traefik"] -->|TLS passthrough| KC["Keycloak"]
    CM["cert-manager"] -->|Certificate| KC
  end
  User["Browser"] -->|HTTPS| Edge
  KC -->|TLS| PG[("PostgreSQL")]
  KC -->|OIDC| App["Application or OpenStack"]
  subgraph Automation
    TF["Terraform + Helm"] --> KC
    A["Ansible"] --> PG
  end
```

## Try the login locally

Use an isolated Docker host with no other kind cluster, port 8443 free and the [pinned tools](examples/kind/README.md) on PATH. No cloud account needed.

```sh
make demo
make demo-test
make demo-clean
```

Look for five PASS lines covering discovery over HTTPS, token issuance, UserInfo, the inherited `member` role and wrong-password rejection. Cleanup deletes the disposable cluster, database and local credentials.

## What you can reuse

| Included | Adapt with the client |
| --- | --- |
| [Keycloak and PostgreSQL demo](examples/kind/README.md) | Browser flow, callback URLs and session policy |
| [TLS deployment and realm automation](docs/deploy.md) | DNS, certificates, secret storage, SAML metadata and entitlements |
| [OpenStack VM example](examples/openstack/README.md) and Ubuntu playbook | Network, host sizing, Keystone mapping and Horizon configuration |

The demo uses a temporary password grant on loopback. The client configuration uses authorization code flow. The VM, ingress, external database and federation paths have static checks only. The reference topology has a single server and database. See the [adoption guide](docs/adoption-guide.md), [operations checklist](docs/operations.md) and [security policy](SECURITY.md).

## Origin and credits

Joel Dag and Moritz Thoma built the original 2023/24 project. This reusable reference implementation retains the [MIT license](LICENSE). The history was cleaned of confidential data for publication. Some historical commits are empty following that cleanup.
