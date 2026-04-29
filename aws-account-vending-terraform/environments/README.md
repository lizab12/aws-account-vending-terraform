# Environments

Each environment is an independent Terraform root module with its own backend configuration and variable inputs.

- `dev`: non-production validation and sandbox account vending.
- `prod`: production account vending and permission assignment.

Run Terraform from inside an environment directory.

```powershell
cd environments/dev
terraform init -backend-config=backend.hcl
terraform plan -var-file=terraform.tfvars
```

