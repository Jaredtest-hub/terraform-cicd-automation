# Section 4 – GitHub OIDC and IAM Role Setup

## Objective
Configure secure authentication between GitHub Actions and AWS without storing long-lived AWS access keys.

## Components Created
- GitHub Actions OIDC identity provider
- IAM role: GitHubActions-Terraform-CICD-Role
- IAM policy: GitHubActionsTerraformCICDPolicy
- GitHub repository variable: AWS_ROLE_ARN

## Security Configuration
- OIDC audience restricted to sts.amazonaws.com
- Trust policy restricted to Jaredtest-hub/terraform-cicd-automation
- Branch restriction: main
- IAM permissions scoped to the Terraform project resources and remote state bucket
- No long-lived AWS access keys stored in GitHub

## Result
GitHub OIDC and IAM configuration completed. Authentication will be tested in the next section through a GitHub Actions workflow.
