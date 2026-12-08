# GitHub Repository and Source Code Security Policy v1

## Status
Approved baseline policy for the YAD repository. This document records required controls; it does not itself change GitHub account or repository settings.

## Repository access
- Keep the YAD repository private.
- Grant access only to named people who need it for their role.
- Review collaborators and permissions periodically and immediately revoke access when no longer needed.
- Require multi-factor authentication on GitHub accounts with repository access.

## Branch protection and change review
- Protect the `main` branch.
- Do not allow direct pushes to `main`; changes should be proposed through pull requests.
- Require review before merging changes into `main`.
- Require automated checks to pass before merging when the CI pipeline is available.
- Keep development work on separate feature or foundation branches until reviewed and approved.
- Do not merge the current foundation branch into `main` without explicit project-owner approval.

## Secrets and sensitive data
- Never commit passwords, API keys, access tokens, private keys, database credentials, bank credentials, or real customer/employee financial data.
- Store runtime secrets in an approved secrets manager or protected deployment environment, not in source files.
- Use least-privilege tokens and rotate credentials if exposure is suspected.
- Use synthetic or anonymized data in development and tests.

## Security monitoring and recovery
- Enable available repository security alerts and dependency review features where supported.
- Review dependency updates and security findings before production releases.
- Preserve repository history and use a documented incident process if a secret or sensitive data is committed.
- If a secret is exposed, revoke/rotate it immediately; deleting the visible file alone is not sufficient.

## Implementation checklist
- Verify repository privacy and collaborator list.
- Verify MFA for every account with access.
- Configure branch protection and pull-request review rules for `main`.
- Configure CI checks and secret scanning where available.
- Recheck settings periodically and after access changes.
