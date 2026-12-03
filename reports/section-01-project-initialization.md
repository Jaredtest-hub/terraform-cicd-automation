# Section 1 - Project Initialization and Architecture

## Objective

Initialize the Terraform CI/CD Automation project and prepare the local development environment.

## Project Workspace

C:\terraform-cicd-automation

## Directory Structure

- .github/workflows
- terraform
- docs
- reports
- evidence

Environment Verification

| Component | Version / Configuration |
|---|---|
| Terraform | 1.17.1 |
| AWS CLI | 2.38.1 |
| Operating System | Windows 11 |
| AWS Account | 366554472163 |
| AWS IAM identity | inno-jared |
| AWS Region | ap-southeast-2 |

## Architecture Overview

GitHub Repository
    |
    v
GitHub Actions
    |
    v
Terraform Format and Validate
    |
    v
Terraform Plan
    |
    v
AWS IAM OIDC Authentication
    |
    v
Terraform Apply
    |
    v
AWS Infrastructure

## Security Approach

Github Actions will authenticate to AWS using
OpenID Connect (OIDC).

Long-term AWS access keys will not be stored 
in GitHub repository secrets.

## Outcome

- Project worksapce initialized.
- Directory structure created.
- README documentation created.
- Terraform installation created.
- AWS CLI installation verified.
- AWS authentication verified.
- AWS region confirmed.

## Status

COMPLETED
