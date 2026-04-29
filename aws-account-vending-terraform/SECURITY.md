# Security Policy

## Reporting Security Issues

Do not open public issues for secrets, privilege escalation paths, or production access problems. Report security issues to the platform security team using your internal security process.

## Secrets Handling

- Use GitHub OIDC for deployment roles.
- Store sensitive runtime values in approved secret managers.
- Do not commit AWS access keys, state files, or private Terraform variable files.
- Rotate any credential that is accidentally committed.

