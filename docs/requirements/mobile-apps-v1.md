# Independent iOS and Android Applications — Requirements v1

## 1. Purpose
YAD shall provide dedicated mobile applications for iOS and Android in addition to the web application. The mobile apps are first-class clients of the same YAD backend and database; they must not maintain separate financial records or bypass server-side controls.

## 2. Supported platforms
- iOS application for supported iPhone versions.
- Android application for supported Android devices and OS versions.
- Persian right-to-left interface as the primary language.
- Responsive layouts for different phone and tablet screen sizes.
- Consistent workflows and permissions across iOS, Android and web.

## 3. First-release mobile features
- Secure sign-in, session management and logout from other sessions where authorized.
- Role-based home screen for CEO, Finance Manager and Employee.
- CEO dashboard with cash position, 90-day forecast, debts, receivables and critical alerts.
- Review, approve, reject or return purchase requests, with mandatory CEO decision for every purchase.
- Review, approve or reject payments under the separate mandatory CEO payment approval workflow.
- View transaction details, project allocations and audit history.
- View and securely preview authorized contracts, invoices and supporting documents.
- Create and track permitted purchase requests.
- Receive and open in-app and push notifications.
- View project summaries, inventory alerts and sales/receivable summaries according to permissions.

## 4. Security
- All authorization decisions must be enforced by the backend, not only by mobile UI.
- Use secure transport (HTTPS/TLS) and platform-protected secure storage for tokens.
- Do not store passwords, API secrets or unrestricted financial datasets in the app.
- Support biometric unlock as a convenience after secure authentication; biometrics must not replace server-side authorization or required approval confirmation.
- Require explicit confirmation for approve/reject actions and show the exact amount, supplier/payee, project allocation and supporting information before confirmation.
- Log approval decisions on the server with the authenticated user, timestamp, decision and relevant record version.
- Support remote session revocation and lost-device response.
- Protect sensitive screens and cached documents; clear sensitive cached data on logout or session expiry.
- Apply role permissions and project-level access consistently.

## 5. Notifications
- Support push notifications for assigned approvals, due dates, liquidity warnings, inventory alerts and daily reports.
- Keep sensitive financial details out of lock-screen notification text by default; open the app to view details.
- Push delivery failure must never alter approval or transaction status.
- Mandatory approval tasks must remain visible in the app until handled.

## 6. Connectivity and offline behavior
- The app may cache limited, non-sensitive data for usability, subject to security policy.
- Approvals, payment actions and other financial changes require a live authenticated connection and server confirmation.
- Do not queue or execute financial approvals offline.
- Clearly indicate stale data and last synchronization time.
- Prevent duplicate submissions using server-side idempotency controls.

## 7. Backend and integration
- Mobile apps use documented, versioned YAD APIs over HTTPS.
- The backend remains the single source of truth.
- Enforce rate limits, access controls, audit logging and API version compatibility.
- The apps must not connect directly to PostgreSQL or directly modify Rahkar accounting data.

## 8. Distribution and maintenance
- Prepare for distribution through the official Apple App Store and Google Play where available and legally/technically feasible.
- Provide a controlled enterprise/private distribution option if public store distribution is unavailable or unsuitable.
- Support app updates, minimum supported OS policies, crash reporting and security updates.
- Store signing keys and release credentials securely outside the source repository.

## 9. First-release scope
The first mobile release should prioritize secure login, CEO dashboard, approval workflows, push notifications, document viewing, purchase request tracking and project/receivable summaries. Full inventory operations, offline workflows and advanced reporting may be phased in after the core mobile controls are validated.

## 10. Technology decision
The cross-platform implementation technology (for example, React Native or Flutter) is not fixed by this requirements document. Select it after evaluating team skills, long-term maintenance, accessibility, Persian RTL support, security and integration with the existing React/TypeScript web and Django REST backend.
