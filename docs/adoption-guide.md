# Introducing single sign-on

| Stage | Client provides | Work and acceptance |
| --- | --- | --- |
| Assessment | Application and IdP owners, current onboarding steps, policy, environment boundaries and recovery objectives | Agree an access matrix including excluded users, stable identifiers and a measured baseline. Owners approve the data flow and rollback path. |
| Pilot | Isolated tenant, DNS, issuer, test users, network access, secret store and budgeted capacity | Deploy with [the runbook](deploy.md). Capture first and repeat login timings. Confirm correct identity and role, denial for an unauthorized user, and no duplicate accounts. |
| Integration | Signed metadata, signing-key rotation contacts, exact callbacks, claim contract and application administrators | Verify code flow in a browser. Test logout, expiry, entitlement removal, revoked sessions and an invalid signature. Confirm each resource server checks issuer, audience and permissions. |
| Handover | On-call owners, maintenance window, alert destinations and retention policy | Operators rotate credentials, restore into isolation and rehearse rollback. Record recovery time and data loss against agreed limits. Hand over state access, change review and incident contacts. |

For OpenStack, include Keystone project isolation and Horizon WebSSO in acceptance. Require an administrator to verify the controller changes. Keep the existing login path available until owners approve cutover. Record exceptions and residual risks before broadening access.
