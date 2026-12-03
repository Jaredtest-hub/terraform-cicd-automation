# Terraform CI/CD Automation with GitHub Actions

## Project Overview

This project demonstrates automated AWS infrastructure management
using Terraform and GitHub Actions.

The CI pipeline automates Terraform formatting, initialization,
validation and planning. AWS authentication uses GitHub Actions
OIDC without storing long-term AWS access keys.

A future deployment stage will introduce controlled Terraform Apply
with manual approval.

## Technologies

- Terraform
- GitHub Actions
- Amazon Web Services (AWS)
- AWS IAM OIDC
- Amazon S3
- Git and GitHub
- Windows PowerShell

## Architecture

GitHub Repository
    |
    v
GitHub Actions Workflow
    |
    v
AWS IAM OIDC Authentication
    |
    v
Terraform Initialization
    |
    v
Terraform Format and Validate
    |
    v
Terraform Plan
    |
    v
AWS Infrastructure State in S3

Future deployment stage:
Terraform Apply with manual approval.

## Project Structure

- .github/workflows: GitHub Actions workflows
- terraform: Terraform configuration files
- iam: AWS IAM trust and permissions policies
- docs: Architecture and technical documentation
- reports: Section completion reports
- evidence: Screenshots and execution evidence

## AWS Configuration

- Region: ap-southeast-2 (Sydney)
- Remote state: Amazon S3
- State locking: S3 native lockfile
- Authentication: GitHub Actions OIDC

## Security

- No long-term AWS access keys stored in GitHub.
- GitHub OIDC trust is restricted to the main branch.
- IAM permissions are scoped to the project's AWS networking
  resources and Terraform remote state bucket.
- S3 state bucket versioning and encryption are enabled.
- S3 public access is blocked.

## Project Status

- Section 1: Project Initialization – Completed
- Section 2: Terraform Infrastructure – Completed
- Section 3: S3 Remote Backend – Completed
- Section 4: GitHub OIDC and IAM – Completed
- Section 5: GitHub Actions CI Pipeline – In Progress

Current workflow supports Terraform formatting, validation
and planning. Terraform Apply and deployment approval will
be implemented in a later stage.
