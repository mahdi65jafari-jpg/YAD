# Disaster Recovery and Business Continuity Policy v1

## Status
Approved recovery objectives and policy. This document records requirements only; no standby server, replication, recovery automation, or disaster-recovery exercise has been configured or completed.

## Recovery objectives
- Recovery Point Objective (RPO): no more than 4 hours of data loss for the critical production database.
- Recovery Time Objective (RTO): restore critical YAD services within 8 hours after a declared major outage.
- These are target objectives, not a guarantee. Validate them through implementation and timed recovery tests before production launch.

## Recovery strategy
- Maintain encrypted backups outside the primary production server and, where feasible, with an independent provider or data center.
- Preserve documented procedures to provision a replacement server and restore the operating system, application, database, documents, configuration, and required secrets.
- Keep infrastructure configuration, deployment instructions, and recovery runbooks version-controlled without storing credentials or encryption keys in Git.
- Define how encryption keys and certificates can be recovered securely by authorized personnel.
- Evaluate a warm standby or other secondary-site arrangement if required to meet the 8-hour RTO; do not assume backups alone will meet this target.
- Keep staging and production isolated during recovery and validate the target environment before switching users to it.

## Recovery sequence
1. Declare the incident and appoint the authorized incident lead.
2. Isolate compromised or unstable systems and preserve relevant evidence.
3. Confirm the latest usable backup and the integrity of required encryption keys.
4. Provision and harden replacement infrastructure.
5. Restore database and documents; apply validated recovery steps to meet the 4-hour RPO target.
6. Restore application services, integrations, access controls, and monitoring.
7. Perform database integrity, financial balance, authentication, and critical workflow checks.
8. Obtain authorized management approval before returning the system to normal operation.
9. Communicate service restoration and document the incident, data gap, and corrective actions.

## Business continuity
- Maintain a controlled manual fallback for urgent payment and cash-management decisions during outages.
- Record fallback transactions with unique references and reconcile them into YAD after service restoration, avoiding duplicate entries.
- The manual fallback must preserve the CEO's required final payment approval.
- Keep emergency contacts, responsibilities, and communication channels documented and accessible outside the production environment.

## Testing and review
- Test database and document restoration at least monthly, consistent with the approved backup policy.
- Conduct a full disaster-recovery exercise at least annually and after major infrastructure changes.
- Measure actual RPO and RTO during tests; document results, failures, and remediation owners.
- Review recovery objectives, provider dependencies, backup retention, key recovery, and continuity procedures before production launch and periodically thereafter.

## Dependencies to resolve before launch
- Select the independent backup provider/location and confirm geographic and legal requirements.
- Decide whether a standby server is necessary and cost-justified.
- Define service priorities, recovery owners, escalation contacts, and communication procedures.
- Verify that the backup schedule and retention policy can practically support the 4-hour RPO.
