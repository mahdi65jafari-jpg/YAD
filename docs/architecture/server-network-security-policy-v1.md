# Server and Network Security Policy v1

## Status
Approved policy. This document records requirements only; firewall rules, monitoring, and server hardening have not yet been configured or deployed.

## Network exposure and firewall
- Deny inbound traffic by default and allow only explicitly required services.
- Expose public web traffic only through approved HTTPS endpoints; do not expose PostgreSQL or internal administration ports to the public internet.
- Restrict SSH and other administrative access to approved identities and, where practical, a VPN or trusted source network.
- Use separate network boundaries for production, staging, backup, and management services where supported.
- Review firewall rules periodically and remove unused services and ports.

## Administrative access
- Use individual named administrator accounts; prohibit shared root or administrator accounts.
- Require MFA for privileged access and use least-privilege permissions.
- Prefer SSH keys or an approved secure access mechanism; disable password-based SSH where operationally feasible.
- Restrict direct root login and use controlled privilege elevation.
- Revoke access promptly when roles change or personnel leave.
- Log administrative sessions and privileged commands where practical.

## Host and service hardening
- Install only required services and packages; remove or disable unused services.
- Apply security updates promptly through a controlled patch process, with testing and rollback planning for critical systems.
- Keep operating system, database, runtime, dependencies, and mobile/web components supported and patched.
- Use secure configuration, file permissions, service accounts, and secret handling.
- Separate application, database, backup, and monitoring privileges.
- Protect time synchronization, DNS, certificates, and TLS configuration.

## Monitoring and detection
- Monitor server availability, CPU, memory, storage, network traffic, and critical service health.
- Centralize security logs with restricted, tamper-resistant access.
- Alert on repeated authentication failures, unusual administrative access, unexpected open ports, service changes, malware indicators, and backup failures.
- Monitor certificate expiry, disk capacity, patch status, and database health.
- Establish an incident escalation and response procedure with named responsibilities before production launch.

## Incident response and recovery
- Maintain procedures to isolate a compromised host, revoke credentials and keys, preserve evidence, restore from verified backups, and communicate incidents.
- Test recovery and incident response exercises periodically.
- Do not use production data in diagnostic reports unless strictly necessary and appropriately protected.

## Implementation and verification
- Complete a server hardening checklist and firewall review before production launch.
- Perform vulnerability scanning and independent security testing before go-live and after material changes.
- Document approved ports, network flows, administrator identities, patch windows, monitoring ownership, and escalation contacts.
- This policy does not itself configure a firewall, monitoring agent, VPN, or server.
