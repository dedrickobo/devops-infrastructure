# Terraform Infrastructure

Infrastructure as Code using Terraform.

## Structure

```
terraform/
├── modules/              # Reusable Terraform modules
│   ├── network/
│   ├── compute/
│   └── storage/
├── environments/         # Environment-specific configurations
│   ├── dev/
│   ├── staging/
│   └── prod/
└── global/               # Shared global resources
```

## Quick Start

```bash
# Navigate to environment
cd environments/dev

# Initialize
terraform init

# Plan changes
terraform plan -out=tfplan

# Apply changes
terraform apply tfplan

# Destroy (be careful!)
terraform destroy
```

## Best Practices

1. **Remote State** - Use remote backends (S3, Azure Blob, GCS)
2. **State Locking** - Enable state locking with DynamoDB/Blob Lock
3. **Workspaces** - Use workspaces for environment isolation
4. **Variables** - Never hardcode sensitive values
5. **Modules** - Create reusable modules for common patterns

## Backend Configuration

```hcl
# backend.tf
terraform {
  backend "s3" {
    bucket         = "my-terraform-state"
    key            = "env/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-locks"
  }
}
```

## Sensitive Files

The following are git-ignored:
- `*.tfstate` / `*.tfstate.backup`
- `.terraform/`
- `*.tfvars` (use `*.tfvars.example`)
