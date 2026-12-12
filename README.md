# GUVI Project 03 – AWS Infrastructure Automation Using Terraform and GitHub Actions

## Project Overview

This project provisions AWS infrastructure using Terraform and automates infrastructure deployment through GitHub Actions.

It demonstrates Infrastructure as Code (IaC), reusable Terraform modules, secure AWS authentication using GitHub Actions OIDC, remote Terraform state management, and an approval-controlled deployment workflow.

## Architecture

The project provisions:

- AWS VPC with CIDR `10.30.0.0/16`
- Two public subnets across two Availability Zones
- Internet Gateway and public route table
- Security Group allowing HTTP traffic
- EC2 Ubuntu 24.04 instance running Nginx
- Elastic IP associated with EC2
- S3 application bucket with versioning and AES256 encryption
- IAM role and instance profile for EC2
- IAM permissions boundary for EC2 access

Terraform state is stored remotely in an encrypted, versioned S3 bucket with S3 lockfile-based state locking.

## Technologies Used

- AWS
- Terraform
- Git and GitHub
- GitHub Actions
- AWS IAM OIDC
- Amazon VPC
- Amazon EC2
- Amazon S3
- Nginx
- PowerShell

## Repository Structure

```text
aws-terraform-github-actions/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── backend.tf
├── versions.tf
├── variables.tf
├── terraform.tfvars.example
├── main.tf
├── outputs.tf
├── .gitignore
└── README.md
```

## Terraform Modules

### Networking Module

Creates:
- VPC
- Public subnets
- Internet Gateway
- Public route table
- Route table associations
- Web Security Group

### Compute Module

Creates:
- EC2 IAM role
- IAM inline S3 read policy
- IAM instance profile
- EC2 instance
- Elastic IP and association
- Nginx web application using EC2 User Data

## Remote State Management

Terraform remote state is configured using Amazon S3.

- State bucket: `subhan0807-project03-tfstate-633800810522`
- State key: `project03/terraform.tfstate`
- Region: `ap-south-1`
- Encryption: AES256
- Versioning: Enabled
- State locking: S3 lockfile

The state bucket is protected by S3 public access block settings.

## GitHub Actions CI/CD Workflow

The GitHub Actions workflow is located at:

`.github/workflows/terraform.yml`

### Terraform Plan Job

1. Checks out the repository.
2. Authenticates to AWS using GitHub OIDC.
3. Verifies AWS identity.
4. Checks Terraform formatting.
5. Initializes Terraform.
6. Validates Terraform configuration.
7. Generates a saved Terraform plan.
8. Uploads the plan as a workflow artifact.

### Terraform Apply Job

1. Waits for approval through the GitHub `production` environment.
2. Authenticates to AWS using GitHub OIDC.
3. Initializes Terraform.
4. Downloads the saved plan artifact.
5. Applies the saved Terraform plan.
6. Displays Terraform outputs.
7. Validates EC2 status and application HTTP response.

## Security Practices

- GitHub Actions uses OIDC instead of long-lived AWS access keys.
- AWS IAM trust policy restricts access to the intended GitHub repository and deployment environment.
- EC2 uses an IAM instance profile and permissions boundary.
- EC2 metadata service requires IMDSv2.
- S3 state bucket uses encryption, versioning, and public access blocking.
- Terraform state, plan files, and local variable files are excluded from Git.

## Deployment Instructions

Prerequisites:

- AWS CLI configured for local Terraform operations.
- Terraform installed.
- Git installed.
- GitHub repository with the required AWS OIDC role and permissions.
- GitHub `production` environment configured.

Local validation:

```bash
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

GitHub Actions deployment:

Push changes to the `main` branch to trigger the workflow. Review the Terraform plan artifact and approve the deployment through the `production` environment when the apply job requests approval.

## Terraform Outputs

After successful deployment, Terraform provides:

- VPC ID
- EC2 instance ID
- Elastic IP
- Application URL
- S3 application bucket name
- EC2 IAM role
- Selected Ubuntu AMI ID

The Nginx landing page is accessible through the application URL after successful deployment.

## Project Status

Terraform configuration and local validation have been completed. GitHub Actions deployment and AWS infrastructure provisioning are pending execution.

## Author

Subhan Aasi

OIDC trust policy updated for GitHub repository identity.

- Verified Terraform plan: 9 to add, 0 to change, 0 to destroy after clearing S3 bucket taint.

- Updated GitHub Actions IAM permissions with iam:ListRolePolicies.

- Updated Terraform IAM role and instance profile read permissions.

- Cleared unnecessary taint from existing EC2 IAM role to preserve AWS resources.
