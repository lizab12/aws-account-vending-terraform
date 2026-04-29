# Operations

## Account Request Checklist

- Business owner
- Technical owner
- Account name
- Unique account email
- Target OU
- Environment type
- Cost center
- Required IAM Identity Center groups
- Required baseline controls

## Apply Process

1. Review request metadata.
2. Add or update account configuration.
3. Open a pull request.
4. Review `terraform plan`.
5. Merge after approval.
6. Apply through controlled deployment.

## Emergency Changes

Emergency production changes should still be captured in pull requests. If break-glass access is used, backfill the Terraform change immediately after service restoration.

