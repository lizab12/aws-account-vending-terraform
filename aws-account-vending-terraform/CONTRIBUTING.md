# Contributing

## Development Standards

- Keep changes small and reviewable.
- Run `terraform fmt -recursive` before opening a pull request.
- Validate each changed environment with `terraform init -backend=false` and `terraform validate`.
- Include a plan summary for account vending changes.
- Never commit real `terraform.tfvars`, state files, credentials, or generated plans.

## Pull Request Expectations

- Explain which accounts, OUs, and permission assignments are changing.
- Link the account request issue when applicable.
- Include risk and rollback notes for production changes.
- Wait for platform owner approval before merging production changes.

