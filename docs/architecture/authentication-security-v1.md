# Authentication and Session Security Decision v1

## Status
Approved design decision for the YAD foundation branch. This records the initial authentication requirements; it does not mean login or MFA has been implemented.

## Decision
Use individual username-and-password accounts for all users. Require multi-factor authentication (MFA) for the CEO and Finance Manager accounts in the first release.

## Login requirements
- Each person has an individual account; shared user accounts are not permitted.
- Passwords are stored only as salted, securely hashed values using a modern password-hashing scheme supported by the backend framework.
- Enforce reasonable password strength and block commonly compromised passwords where practical.
- Rate-limit login attempts and apply temporary throttling or lockout protections against repeated failures.
- Do not reveal whether a username exists in authentication error messages.
- Record successful and failed login events with timestamp and relevant security metadata.

## Multi-factor authentication
- Require MFA for CEO and Finance Manager accounts.
- Prefer time-based one-time passwords (TOTP) from an authenticator application rather than SMS as the primary MFA method.
- Provide securely generated, single-use recovery codes and explain how to store them safely.
- Recovery and MFA reset must use a verified, auditable administrative process; never bypass MFA silently.
- Employee MFA may be enabled by policy or required later based on access risk.

## Session security
- Automatically expire inactive sessions after a configurable period.
- Provide explicit logout and invalidate the server-side session on logout.
- Rotate session identifiers after login and privilege changes.
- Use secure, HTTP-only, same-site cookies and HTTPS in production.
- Protect state-changing requests against CSRF and apply appropriate session controls.
- Allow the CEO or authorized administrator to revoke active sessions when an account is suspected compromised.

## Audit and privacy
- Log login successes and failures, logout events, MFA enrollment and recovery, password changes, and session revocations.
- Never log passwords, one-time codes, recovery codes, or session secrets.
- Restrict access to authentication logs and retain them according to an approved retention policy.

## Implementation boundary
- Authentication and authorization are enforced by the Django backend, not by frontend-only checks.
- Production deployment must use HTTPS and securely managed secrets.
- Exact inactivity timeout, password policy values, log retention, and operational recovery procedures must be set before production launch.

## Scope
This is an approved security design decision only. No user accounts, passwords, MFA devices, or production server settings have been created or changed by recording this document.
