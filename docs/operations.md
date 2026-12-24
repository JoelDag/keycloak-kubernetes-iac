# Operating the reference deployment

## Backup and restore

1. Agree recovery point and time objectives. Schedule encrypted, access-controlled PostgreSQL backups with off-host retention. Use WAL archiving for point-in-time recovery where required. For a logical snapshot use a protected libpq service profile with verified TLS and a compatible client. Run `pg_dump -Fc -d service=sso -f sso.dump` on encrypted storage outside the checkout. Verify with `pg_restore --list sso.dump` and a test restore.
2. Record the deployed Git revision, image digest, database version, role grants, provider locks, encrypted state versions and references to separately backed-up secrets, trust roots and signing keys. Realm exports alone are insufficient.
3. Restore into an isolated environment with mail, federation and outbound actions blocked. Recreate the database owner and empty database, then run `pg_restore --exit-on-error --no-owner --role=keycloak -d service=sso_restore sso.dump` as an authorized restore operator. Start the same Keycloak version, without bootstrap credentials. Check discovery, keys, user counts, login, denial and memberships. Review restored sessions and rotate compromised keys before traffic resumes.
4. For cutover, stop writes, take a final consistent backup and verify the target and DNS. Keep the prior environment fenced. Record measured recovery times and restore evidence.

## Upgrade and rollback

Read [Keycloak migration notes](https://www.keycloak.org/docs/latest/upgrading/), database compatibility, K3s and bundled Traefik releases, cert-manager CRD notes and provider changes. Upgrade one layer at a time on a restored copy. Review image digests, checksums and lockfile diffs, then run CI and the client browser tests. Review Terraform plans for replacement. Schedule downtime for this single-instance deployment.

Take a pre-change snapshot and stop traffic before migrations. If schema changes break login, stop the new writer and restore the matching pre-upgrade database, application, secrets and configuration together. Reconcile state before applying again. Avoid pointing an older binary at a migrated schema.

## Before live traffic

- Design redundant control plane, database failover and clustered Keycloak sessions. Replace the single replica, local cache and Recreate strategy together. Test node loss, capacity and upgrade behavior.
- Validate ingress isolation, egress rules, database source address and certificate renewal. Deploy audit retention, monitoring and alerts for failed sign-ins, latency, expiry, database storage and backup failures.
- Review MFA, account linking, session expiry, entitlement revocation, break-glass access and data minimization. Protect the master realm separately. Remove temporary administrators.
- Test restore, version rollback, disaster recovery and application-specific authorization with owners. None of these exercises is covered by the local demo.
