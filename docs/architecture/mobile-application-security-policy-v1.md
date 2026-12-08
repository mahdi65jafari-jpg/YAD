# Mobile Application Security Policy (v1)

## Status
Approved design requirement for the YAD iOS and Android applications. This document records policy; it does not mean controls have been implemented or tested.

## 1. Authentication and authorization
- Each person uses an individual YAD account; shared accounts are prohibited.
- Biometric unlock (Face ID, Touch ID, or Android biometrics) is a convenience layer and must not replace server-side authentication or authorization.
- The backend is the authoritative enforcement point for roles, permissions, payment approvals, and sensitive actions.
- Use short-lived access tokens and a secure refresh-token lifecycle, including rotation, expiry, and server-side revocation.
- Require re-authentication for high-risk actions according to the central security policy.

## 2. Device storage and local data
- Store the minimum data needed for the mobile experience; do not cache complete bank statements, full financial ledgers, or unnecessary personal data.
- Store credentials and cryptographic material only in platform-backed secure storage: iOS Keychain and Android Keystore.
- Encrypt any permitted local cache and clear sensitive cached data on logout, session revocation, or expiry.
- Never store passwords, access tokens, keys, or sensitive financial records in plaintext, application logs, analytics, or crash reports.

## 3. Online-only sensitive actions
- Payment approval, purchase approval, and other sensitive financial actions must require a live authenticated connection to the YAD backend.
- Offline mode must never queue or finalize a payment approval.
- The server must validate the current user, role, approval authority, transaction version, and workflow state at the time of the action.

## 4. Device and session management
- Register devices and associate authenticated sessions with the user and device.
- Provide the ability for authorized administrators to revoke a device session remotely; users must also be able to sign out.
- Revocation must invalidate server-side credentials and cause the app to clear locally cached sensitive data when it next receives the revocation or logout instruction.
- Record device registration, login, logout, session revocation, and relevant security events in the audit trail.

## 5. Network and API security
- All production API traffic must use HTTPS with modern TLS and normal certificate validation.
- Do not disable certificate validation or accept untrusted certificates in production.
- Apply server-side rate limits, authorization checks, input validation, and abuse monitoring to mobile API endpoints.
- Do not embed API secrets, signing secrets, or privileged credentials in the mobile application.

## 6. Notifications, screenshots, and data leakage
- Push notification payloads must not contain account balances, bank details, payment amounts, or other sensitive financial information; use generic alerts that require secure sign-in to view details.
- Minimize sensitive content in app-switcher previews and clipboard operations.
- Apply platform screenshot/recording protections to sensitive screens where technically supported and appropriate; do not treat these protections as a guarantee against capture.
- Avoid exposing sensitive data through logs, third-party analytics, keyboard suggestions, or diagnostic exports.

## 7. Device integrity and permissions
- Request only operating-system permissions required for a clearly defined feature.
- Rooted or jailbroken device detection may be used as a risk signal and may trigger additional controls, but must not be the sole security boundary.
- Provide clear user-facing explanations for sensitive permissions and avoid unnecessary background access.

## 8. Build and release integrity
- Protect signing keys and release credentials outside the source repository.
- Restrict release permissions to authorized maintainers and preserve a traceable release history.
- Scan dependencies and build artifacts for known vulnerabilities and secrets.
- Distribute production builds only through approved release channels and verify release integrity.

## 9. Audit and privacy
- Log security-relevant events without recording passwords, tokens, private keys, or unnecessary sensitive payloads.
- Apply role-based access and retention controls to device and security logs.
- Collect only data necessary to operate, secure, and support the application.

## 10. Acceptance criteria before launch
- Verify secure authentication, session expiry, token rotation, and remote revocation.
- Verify that sensitive data is not stored in plaintext and that logout clears permitted local cache.
- Verify that payment and purchase approvals cannot be completed offline.
- Verify server-side authorization for every sensitive API action.
- Verify notification payloads contain no sensitive financial details.
- Test supported iOS and Android versions, including device-loss and session-revocation scenarios.
- Complete security review and record test evidence before production release.
