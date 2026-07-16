# Security Policy

## Reporting

Do not open a public issue for a suspected vulnerability. Contact the repository owner privately with reproduction steps and impact.

## Controls demonstrated

- GitHub Actions permissions use least privilege.
- AWS authentication uses workload identity federation rather than static access keys.
- Container execution is non-root with Linux capabilities dropped.
- Root filesystem is read-only and service-account token mounting is disabled.
- ECR scans images and prevents mutable release tags.
- CI fails on high or critical filesystem findings.
- Secrets and Terraform state are excluded from source control.

This repository contains no production credentials. Example values must always be replaced through protected CI environments or an external secret manager.

