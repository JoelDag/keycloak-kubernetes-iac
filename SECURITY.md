# Security

Report suspected vulnerabilities privately through GitHub private vulnerability reporting if enabled, or via the repository owner's agreed private channel. Include the revision, affected component and redacted reproduction steps. Keep credentials, state, logs and identity assertions out of issues.

Assume any credential committed to source control has been exposed. Revoke it, invalidate related sessions, rotate downstream credentials and review access logs. History filtering alone cannot revoke copies. Restrict access to backups and mirrors.

Use a dedicated namespace, encryption at rest, restricted RBAC, an enforcing network-policy implementation and a trusted issuer. Keep the management port private. Limit access to the admin console at a trusted boundary before rollout. The passthrough route forwards all paths and cannot filter them. Require MFA for human administrators and verify proxy source addresses before enabling IP-based controls.

The test cluster contains throwaway credentials and local Terraform state. Only use it on a trusted host. Never expose the port forward or reuse the test grant. Review [operations](docs/operations.md) before deploying.
