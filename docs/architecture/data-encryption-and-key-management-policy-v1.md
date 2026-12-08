# Data Encryption and Key Management Policy v1

## Status
Approved policy. This document records security requirements only; encryption, key management, and backup encryption are not yet configured or deployed.

## Data classification
- Classify financial records, bank information, identity data, contracts, invoices, payment evidence, and backups as confidential or restricted according to sensitivity.
- Minimize collection, copying, export, and retention of sensitive data.
- Use synthetic or anonymized data in development and testing wherever possible.

## Encryption in transit
- Require HTTPS with modern TLS for all browser, mobile, API, and administrative connections.
- Prohibit transmission of confidential information over unencrypted channels.
- Validate certificates and use secure service-to-service connections.

## Encryption at rest
- Encrypt production database storage, document/object storage, server disks, and all backup copies.
- Use authenticated, modern encryption such as AES-256-GCM or an equivalently strong maintained standard.
- Apply encryption to mobile-device local storage for any permitted sensitive cached data; avoid storing financial records locally unless necessary.
- Keep secrets, credentials, and cryptographic keys out of source code, repositories, logs, and ordinary configuration files.

## Key management
- Store encryption keys separately from the data they protect, preferably in a managed key-management service or a dedicated secrets/key vault.
- Restrict key access by least privilege and separate key administration from routine application access.
- Require strong authentication and audit all key creation, use, rotation, disablement, and recovery operations.
- Define key rotation intervals and rotate keys promptly after suspected compromise or personnel/access changes.
- Maintain protected, tested key-recovery procedures; encrypted backups are unusable without recoverable keys.
- Never send encryption keys alongside encrypted backups or documents.

## Backups and exports
- Encrypt backups before they leave the production server and retain them in an independent location/provider.
- Encrypt sensitive exports and limit their recipients, lifetime, and download permissions.
- Log backup creation, transfer, restore, export, and key-use events.
- Test restoration, key recovery, and integrity verification periodically.

## Implementation and verification
- Select concrete algorithms, key-management technology, rotation intervals, and recovery ownership before production launch.
- Threat-model storage, mobile devices, administrators, backups, and third-party integrations.
- Test encryption coverage, access controls, key rotation, revocation, recovery, and restore procedures.
- This policy does not itself configure encryption or provision a key-management service.
