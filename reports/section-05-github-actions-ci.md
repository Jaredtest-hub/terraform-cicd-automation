# Section 5 - GitHub Actions Terraform CI

## Objective

Implement an automated Terraform Continuous Integration (CI) pipeline using GitHub Actions and AWS OIDC authentication.

## Workflow Configuration

Workflow file:
.github/workflows/terraform-ci.yml

Terraform version: 1.17.1
AWS Region: ap-southeast-2

## Pipeline Stages

1. Checkout repository
2. Setup Terraform
3. Authenticate to AWS using GitHub OIDC
4. Verify AWS identity
5. Terraform Format Check
6. Terraform Init
7. Terraform Validate
8. Terraform Plan

## AWS Authentication

GitHub Actions authenticates with AWS using an IAM role through OpenID Connect.

IAM Role:
GitHubActions-Terraform-CICD-Role

OIDC Provider:
token.actions.githubusercontent.com

The IAM trust policy restricts access to the intended GitHub repository and main branch using the actual OIDC subject claim.

No long-lived AWS access keys are stored in GitHub repository secrets.

## Troubleshooting

The initial GitHub Actions execution failed during AWS OIDC authentication.

Root cause:
The actual GitHub OIDC subject claim included immutable GitHub owner and repository IDs. The original AWS IAM trust policy expected a different subject format.

Resolution:
Inspected the actual OIDC token claims and updated the IAM role trust policy to match the exact subject claim.

Subsequent workflow execution successfully authenticated with AWS.

## Validation Results

| Check | Result |
|---|---|
| Repository checkout | Passed |
| Terraform setup | Passed |
| AWS OIDC authentication | Passed |
| AWS identity verification | Passed |
| Terraform formatting | Passed |
| Terraform initialization | Passed |
| Terraform validation | Passed |
| Terraform plan | Passed |

## GitHub Actions Evidence

Final successful CI run:
https://github.com/Jaredtest-hub/terraform-cicd-automation/actions/runs/47028981408

Additional troubleshooting runs:
- https://github.com/Jaredtest-hub/terraform-cicd-automation/actions/runs/47028508595
- https://github.com/Jaredtest-hub/terraform-cicd-automation/actions/runs/47026043749
- https://github.com/Jaredtest-hub/terraform-cicd-automation/actions/runs/47022670692

## Security Considerations

- Uses GitHub OIDC instead of long-lived AWS access keys.
- Restricts role assumption to the intended repository and main branch.
- Uses a dedicated IAM role and attached IAM policy.
- Stores Terraform state remotely in an S3 bucket.
- Enables S3 versioning and server-side encryption.
- Enables S3 public access blocking.
- CI performs Terraform Plan only; it does not automatically apply infrastructure changes.

## Outcome

Successfully implemented and tested an automated Terraform CI pipeline using GitHub Actions, AWS IAM OIDC authentication and an S3 remote backend.

Status: Completed
