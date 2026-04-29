# AWS Account Vending Terraform

Standard repository scaffold for vending AWS accounts with Terraform. The layout is designed for AWS Organizations, Control Tower Account Factory, IAM Identity Center access assignment, and repeatable account baselines.

## What This Repo Provides

- A predictable Terraform module structure for account vending.
- Separate `dev` and `prod` environment entry points.
- GitHub Actions for formatting, validation, linting, and security scanning.
- Starter documentation for design decisions and operating procedures.
- Pull request and account request templates.

## Repository Layout

```text
.
├── .github/
│   ├── ISSUE_TEMPLATE/
│   └── workflows/
├── docs/
├── environments/
│   ├── dev/
│   └── prod/
├── examples/
│   └── account-request/
├── modules/
│   ├── account-baseline/
│   ├── account-factory/
│   └── iam-identity-center/
├── policies/
└── scripts/
```

## Prerequisites

- Terraform `>= 1.6`
- AWS CLI v2
- An AWS Organizations management or delegated admin account
- A remote Terraform state backend such as S3 with DynamoDB locking
- GitHub Actions OIDC role in AWS for CI/CD

## Quick Start

1. Configure your backend in `environments/dev/backend.hcl`.
2. Copy `environments/dev/terraform.tfvars.example` to `terraform.tfvars`.
3. Update organization IDs, OU IDs, regions, and permission set mappings.
4. Run:

```powershell
cd environments/dev
terraform init -backend-config=backend.hcl
terraform fmt -recursive
terraform validate
terraform plan
```

## Recommended Workflow

1. Account owners submit an account request issue.
2. Platform team reviews OU, email, cost center, environment, and access needs.
3. Terraform change is opened through pull request.
4. CI validates formatting, linting, security checks, and plan.
5. Approved changes are applied from a protected branch or deployment workflow.

## Security Notes

- Do not commit AWS credentials, state files, or generated plans containing secrets.
- Use GitHub OIDC instead of long-lived AWS keys.
- Keep production applies behind environment protection rules.
- Require at least one platform owner approval for `prod`.

