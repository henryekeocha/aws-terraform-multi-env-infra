# Multi-Environment AWS Infrastructure Automation (Terraform)

Production-ready AWS infrastructure provisioned using Terraform, featuring modular architecture, remote state management, environment isolation (dev/prod), automated quality controls, and network observability via VPC Flow Logs.

## Overview

This project provisions a production-style AWS networking foundation using Infrastructure as Code (IaC). It is designed to simulate real-world DevOps and platform engineering practices, including:

- Multi-environment isolation (dev & prod)
- Secure remote state with locking
- Modular Terraform structure
- Automated CI quality enforcement
- Network-level observability

The goal is to demonstrate production-ready infrastructure discipline—not just resource creation.

## Architecture

Each environment (dev and prod) provisions:

- VPC
- Public & private subnets (multi-AZ)
- Internet Gateway
- NAT Gateway (private subnet egress)
- Route tables and associations
- Security groups
- VPC Flow Logs → CloudWatch

Remote Terraform state is stored in:

- S3 (encrypted + versioned)
- DynamoDB (state locking for concurrency protection)

Each environment maintains a separate state file:

- dev/terraform.tfstate
- prod/terraform.tfstate

This prevents cross-environment drift or accidental changes.

## Project Structure

```
terraform-aws-infra/
│
├── global/
│   └── backend-bootstrap/      # Creates S3 + DynamoDB remote state
│
├── modules/
│   └── vpc/                    # Reusable VPC module
│
├── envs/
│   ├── dev/                    # Dev environment
│   └── prod/                   # Prod environment
│
├── .github/workflows/          # GitHub Actions CI
├── .pre-commit-config.yaml     # Local quality gates
├── .tflint.hcl                 # Lint configuration
└── Makefile                    # Convenience commands
```

## Remote State Management

To enable safe team collaboration:

- S3 stores Terraform state
- Versioning prevents accidental state loss
- DynamoDB prevents concurrent terraform apply
- Separate state keys isolate environments

This mirrors production team setups.

## Observability

Each VPC includes:

- VPC Flow Logs
- CloudWatch Log Groups
- IAM role for log publishing
- Configurable retention

Flow Logs capture network metadata (ACCEPT/REJECT traffic), supporting:

- Debugging connectivity issues
- Security investigation
- Audit visibility

## Automated Quality Gates

This project enforces infrastructure discipline using:

### Local (Pre-Commit)

Runs automatically before every commit:

- terraform fmt
- terraform validate
- tflint

Blocks invalid or poorly structured infrastructure changes.

### Remote (GitHub Actions CI)

On push / PR:

- Validates formatting
- Runs Terraform validation
- Runs TFLint checks
- Fails the pipeline if standards are violated

Prevents broken infrastructure from being merged.

## How to Deploy

### 1. Bootstrap Remote State

```
cd global/backend-bootstrap
terraform init
terraform apply
```

Capture:

- S3 bucket name
- DynamoDB table name

Update backend.tf in dev/prod with those values.

### 2. Deploy Dev

```
cd envs/dev
terraform init
terraform apply
```

### 3. Deploy Prod

```
cd envs/prod
terraform init
terraform apply
```

## Cleanup

Destroy environments when finished:

```
cd envs/prod
terraform destroy

cd ../dev
terraform destroy
```

Then optionally destroy backend:

```
cd global/backend-bootstrap
terraform destroy
```

## Tools Used

- Terraform
- AWS (VPC, IAM, S3, DynamoDB, CloudWatch)
- TFLint
- Pre-commit
- GitHub Actions

## Key Engineering Concepts Demonstrated

- Infrastructure as Code (IaC)
- Modular Terraform design
- Environment isolation
- Remote state + locking
- CI-enforced infrastructure quality
- Network observability
- Secure-by-default configurations

## Author

Henry Ekeocha  
DevOps & Cloud Engineer