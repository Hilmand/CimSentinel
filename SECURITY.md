# Security Policy

## Scope

CimSentinel is a read-only collection module, but its output can contain sensitive system, user, registry, and security data. Use it only on systems and networks where you have explicit authorization.

## Reporting a vulnerability

Please do not open a public issue for a suspected security vulnerability. Contact the repository maintainer privately with a description, affected version, reproduction steps, and any relevant logs or proof of concept. Remove secrets and personal data from reports.

## Operational guidance

- Protect collected output as sensitive incident-response material.
- Validate CIM permissions and firewall scope before broad collection.
- Review changes before importing a module into an investigation environment.
- Re-sign release artifacts after any source or packaging change if your organization requires signed PowerShell modules.
