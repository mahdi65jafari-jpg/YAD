# User Authentication and Access Security Policy v1

## Status
Approved baseline security policy. This document records requirements only; it does not create user accounts or configure authentication.

## Authentication
- Every person must use an individual account; shared accounts are prohibited.
- Require strong passwords and securely hashed password storage using a modern password-hashing algorithm.
- Require multi-factor authentication (MFA) for the CEO and Finance Manager. Prefer time-based one-time passwords (TOTP) with secure recovery codes.
- Make MFA available to employees and encourage its use; enforce it where risk or access level requires.
- Apply rate limits and temporary protections against repeated failed login attempts.

## Sessions
- Automatically expire sensitive user sessions after 15 minutes of inactivity.
- Require re-authentication for high-risk actions, especially final payment approval and sensitive account/security changes.
- Use secure, HTTP-only cookies, HTTPS, CSRF protections, and appropriate session rotation/revocation.
- Provide administrators with the ability to revoke active sessions.

## Monitoring and account administration
- Log successful and failed login attempts, session events, MFA changes, account lockouts, and administrative security actions.
- Provide an authorized administrator with the ability to immediately disable an account and revoke its sessions.
- Review access rights when a user's role changes or employment ends.
- Never store passwords, MFA secrets, recovery codes, or API keys in the Git repository or application logs.

## Authorization
- Enforce role permissions on the backend, not only in the user interface.
- Preserve the approved CEO final-approval requirement for all payments.
- Finance Manager and Employee roles must not bypass CEO approval.
- Record security-sensitive actions in the audit trail.

## Implementation and verification
- Use secure password reset and MFA recovery procedures.
- Test authentication, authorization, session expiry, account disablement, and audit logging before production launch.
- Review the policy periodically and after material security incidents.
