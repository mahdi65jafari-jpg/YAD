# Mobile Technology Decision v1

## Status
Approved for the first implementation baseline.

## Decision
Use **React Native with TypeScript** to build dedicated iOS and Android applications for YAD.

## Rationale
- Reuses the React and TypeScript ecosystem already selected for the web frontend.
- Supports a shared mobile codebase for iOS and Android, reducing duplicated implementation and maintenance.
- Integrates with the existing Django REST Framework backend through authenticated APIs.
- Supports Persian right-to-left interfaces and platform-native capabilities.

## Architecture and security requirements
1. The iOS and Android apps are separate installable applications built from one React Native codebase.
2. Both apps use the same YAD backend and PostgreSQL data source through documented HTTPS APIs only.
3. Mobile clients must never connect directly to PostgreSQL or to Rahkar's database.
4. Authentication, role permissions, approval rules, and validation are enforced by the backend; hiding a control in the app is not authorization.
5. CEO payment approvals require a live authenticated connection and server-side authorization. Offline approval is not permitted.
6. Use platform secure storage for credentials/tokens; do not store passwords in plaintext.
7. Support Persian RTL, accessible controls, secure document viewing, and push notifications.
8. Push notifications must not expose sensitive financial details on a locked screen.
9. Include automated tests for authentication, permissions, payment approval flows, and critical financial screens.
10. App signing, release credentials, and production secrets must be stored outside the source repository.

## Scope note
This decision selects the mobile application technology. It does not mean that either app has been implemented, published, or connected to a production server.
