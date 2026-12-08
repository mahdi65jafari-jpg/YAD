# UI Component Library Decision v1

## Status
Approved design decision for the YAD foundation branch. This records the selected UI component library; it does not mean the interface has been implemented.

## Decision
Use **Material UI (MUI)** as the primary React component library, with TypeScript.

## Rationale
- Provides mature components for data-heavy business applications.
- Includes tables, forms, dialogs, navigation, feedback, and layout primitives.
- Supports theme customization to establish a consistent YAD visual language.
- Can be configured for Persian and right-to-left (RTL) presentation.

## YAD interface requirements
- Configure RTL direction consistently at the application theme and component styling levels.
- Use Persian labels and appropriate Persian-friendly typography.
- Build reusable components for financial amounts, transaction status, approval actions, project allocation, and due-date alerts.
- Keep dense financial tables readable on desktop and usable on mobile through responsive layouts.
- Apply consistent visual states for pending, approved, rejected, overdue, loading, and validation errors.
- Ensure color is not the only indicator of status; include text or icons and accessible contrast.

## Architecture and security boundaries
- MUI is a presentation library, not an authorization or business-rules layer.
- All permissions, CEO payment approval rules, allocation validation, and audit enforcement remain on the Django backend.
- Custom YAD components should wrap or compose MUI components rather than duplicating business logic in the UI.

## Scope
This decision selects the component library only. Branding, exact colors, typography, page layouts, authentication screens, and detailed UX flows remain to be designed and reviewed separately.
