# Development and Test Environment Isolation Policy v1

## Status
Approved requirement for YAD. This document records the environment design; no test or production infrastructure has yet been provisioned.

## Environment separation
- Maintain separate development, test/staging, and production environments.
- Production and test environments must use separate databases, credentials, storage locations, and access permissions.
- Test systems must not connect to the production database or production file storage.
- Production secrets must never be copied into development or test environments.
- Deployments to production require a reviewed and approved release process.

## Test data
- Use synthetic or anonymized data in development and testing.
- Do not use real company bank details, customer/employee personal information, or live financial records in test environments unless explicitly approved under a documented, legally compliant process with appropriate safeguards.
- Test imports and integrations with Rahkar using sample or sanitized files before any production exchange.

## Access and change control
- Restrict production access to authorized administrators.
- Developers should use development/test environments for routine work.
- Apply role-based access and audit logging in every environment.
- Keep environment-specific configuration and secrets outside the source repository.
- Do not merge the foundation branch into main or deploy to production without explicit project-owner approval.

## Release verification
- Run automated tests and security checks in the test environment.
- Verify database migrations, backup/restore procedures, permissions, payment approval controls, and audit trails before release.
- Maintain a documented rollback plan for production deployments.

## Implementation gate
Before launch, provision isolated environments, configure network and credential separation, establish deployment controls, and verify that test workloads cannot access production data or services.
