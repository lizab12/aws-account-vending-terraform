# Architecture

The account vending workflow is split into three responsibilities:

1. `account-factory` provisions or tracks AWS accounts and places them in the requested OU.
2. `iam-identity-center` assigns permission sets to groups for the new account.
3. `account-baseline` applies repeatable guardrails, tags, budgets, and account-level setup.

## Recommended AWS Pattern

- Use AWS Control Tower Account Factory where Control Tower is enabled.
- Use AWS Organizations APIs only when Control Tower is not part of the platform.
- Keep account creation in a central management pipeline.
- Apply baselines through either direct provider aliases or a separate delegated pipeline.

## State Strategy

Use separate state per environment:

- `environments/dev`
- `environments/prod`

Production state should live in a dedicated S3 bucket with versioning, encryption, and DynamoDB state locking.

