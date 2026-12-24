# Local proof

Run from the repository root on a trusted Linux amd64 host with Docker, Bash, Make, curl, OpenSSL and Python 3. Use kind 0.33.0, kubectl 1.38.0, Helm 4.3.3 and Terraform 1.17.3. [Download URLs and SHA-256 checksums](../../scripts/tools.lock) match CI. Allow registry access, a free loopback port 8443, several GB of memory and no other kind cluster.

1. `make demo` creates kcdemo and an isolated kubeconfig. Helm starts PostgreSQL 17 and Keycloak with a two-day local certificate. Terraform applies the identity configuration to a fresh realm.
2. `make demo-test` opens a temporary loopback tunnel and checks discovery, tokens, UserInfo, group-derived role and rejection. It does not exercise browser redirects, SAML or OpenStack. This is a smoke test, not a JWT validation library.
3. `make demo-clean` verifies the Docker node ID before deleting the cluster and .demo. Docker image caches remain. Run cleanup even after a failed test.

The disposable database uses emptyDir, a single PostgreSQL bootstrap account and an internal non-TLS connection. An isolated cluster is essential. Do not rely on kind to enforce NetworkPolicy. Recreate after a database pod replacement. Only the exact demo URL enables the temporary user and password grant.

For troubleshooting use `kubectl --kubeconfig=.demo/config -n identity get pods`. Check local .demo/apply.log and .demo/forward.log privately. If the ownership check fails, verify the host and Docker context before removing any local files.
