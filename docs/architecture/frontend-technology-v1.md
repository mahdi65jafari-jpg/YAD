# Frontend Technology Decision v1

## Status
Approved design decision for the YAD foundation branch. This document records the selected technology; it does not mean the frontend has been implemented or deployed.

## Decision
Use **React + TypeScript** for the YAD web frontend.

## Rationale
- React supports a modular interface for dashboards, transaction workflows, approvals, and reporting.
- TypeScript adds static type checking and helps reduce interface/API integration errors.
- The ecosystem supports responsive web applications for desktop, tablet, and mobile browsers.
- The frontend can communicate with the backend through documented Django REST Framework APIs.

## Application requirements
- Provide a responsive interface usable on desktop and mobile, including iPhone browsers.
- Support role-based navigation and actions for CEO, finance manager, and employees.
- Enforce authorization on the backend; hiding a button in the frontend is not a security control.
- Show transaction status, project allocations, approval history, due dates, and audit-relevant details clearly.
- Provide accessible forms, validation messages, loading states, and error handling.
- Support Persian language and right-to-left (RTL) layout as a first-class requirement.
- Keep API communication separate from presentation components.
- Do not store passwords, API secrets, or other sensitive credentials in frontend source code.

## Integration
- Backend: Python, Django, and Django REST Framework.
- Frontend consumes authenticated backend APIs over HTTPS.
- API contracts and validation rules are defined by the backend and documented for frontend use.
- Excel import/export is handled through controlled backend workflows; the browser must not connect directly to the Rahkar database.

## Implementation boundary
This is a technology selection only. Component library, visual design system, authentication flow, build tooling, and deployment approach remain separate decisions to be confirmed before implementation.
