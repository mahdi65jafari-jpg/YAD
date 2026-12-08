# YAD Release Management and Deployment Policy v1

## Status
Approved release-process requirement. This document records the policy; no CI/CD pipeline or deployment environment has yet been configured.

## Release stages
1. Develop changes on a feature branch; do not work directly on main.
2. Open a pull request targeting the approved integration branch or main, as appropriate to the repository workflow.
3. Run automated tests, code-quality checks, dependency/security checks, and database migration checks.
4. Deploy the candidate release to the isolated test/staging environment.
5. Complete acceptance checks for role permissions, CEO payment approvals, transaction allocation, audit logs, imports/exports, and backup/restore compatibility.
6. Obtain explicit project-owner approval before production deployment.
7. Deploy the approved, identified release to production and record the deployment outcome.
8. Monitor the release and retain a tested rollback procedure.

## Approval and separation of duties
- No production deployment may occur solely because automated checks passed.
- Production deployment requires explicit approval from the authorized project owner/CEO.
- A developer or automated pipeline must not bypass required review or approval controls.
- Changes to financial controls, access permissions, payment workflows, or database schemas require specific review.

## Database and data safety
- Back up production data before any production database migration.
- Test migrations and rollback/forward-recovery procedures in staging first.
- Never run destructive or unverified migrations against production.
- Do not use production data in staging unless explicitly approved and safely anonymized.

## Release records
For each release, record the version/tag, source commit, change summary, test results, reviewer/approver, deployment time, migration details, and rollback reference.

## Implementation gate
Before production launch, configure protected branches and required reviews, automated CI checks, staging deployment, controlled production approval, deployment secrets outside the repository, and monitoring/rollback procedures. Verify each control in GitHub and the deployment platform; documentation alone does not activate these controls.
