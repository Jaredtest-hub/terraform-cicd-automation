# Terraform CI/CD Automation — Architecture

## 1. Overview

This document describes the architecture of the Terraform CI/CD Automation project.

The solution uses GitHub Actions for continuous integration and controlled deployment, Terraform for infrastructure provisioning, AWS IAM OIDC for authentication, and Amazon S3 for remote state storage.

## 2. CI/CD Architecture

The workflow is divided into three stages:

- **CI:** Automatically checks Terraform formatting, initialization, validation, and planning.
- **CD Plan:** Manually triggered workflow that generates and stores a Terraform execution plan.
- **CD Apply:** Manually triggered workflow that validates the approved plan details and applies the saved plan.

```mermaid
flowchart TD
    A["Developer pushes changes"] --> B["GitHub Repository"]
    B --> C["GitHub Actions CI"]
    C --> D["Terraform Format and Validate"]
    D --> E["Terraform Plan"]

    F["Manual CD Plan Trigger"] --> G["GitHub Actions CD Plan"]
    G --> H["AWS Authentication using OIDC"]
    H --> I["Terraform Plan"]
    I --> J["Upload Plan Artifact"]

    J --> K["Manual CD Apply Trigger"]
    K --> L["Validate Plan Run and Confirmation"]
    L --> M["Download Saved Plan"]
    M --> N["AWS Authentication using OIDC"]
    N --> O["Terraform Apply"]
```
## 3. AWS Infrastructure Architecture

Terraform provisions a basic AWS network infrastructure in the Asia Pacific (Sydney) region.

The infrastructure consists of:

- One VPC with CIDR range `10.50.0.0/16`
- One public subnet with CIDR range `10.50.1.0/24`
- One Internet Gateway
- One public route table
- One route table association
- One security group with no inbound rules

```mermaid
flowchart TD
    A["AWS Cloud - ap-southeast-2"] --> B["VPC - 10.50.0.0/16"]
    B --> C["Public Subnet - 10.50.1.0/24"]
    B --> D["Internet Gateway"]
    C --> E["Public Route Table"]
    E --> D
    C --> F["Route Table Association"]
    C --> G["Security Group"]
```

## 4. Terraform Remote State Architecture

Terraform state is stored remotely in Amazon S3.

The S3 backend provides:

- State versioning
- Server-side encryption using AES256
- S3 public access blocking
- Native Terraform state locking using `use_lockfile = true`

The remote state configuration uses the following S3 location:

- Bucket: `jared-cicd-terraform-state-366554472163-ap-southeast-2`
- Key: `terraform-cicd-automation/terraform.tfstate`
- Region: `ap-southeast-2`

## 5. Authentication and Security

GitHub Actions authenticates to AWS using IAM OpenID Connect (OIDC).

The workflow assumes an IAM role without storing long-lived AWS access keys in GitHub Secrets.

Security controls include:

- Restricted OIDC trust policy for the specific GitHub repository and main branch
- IAM permissions scoped to the Terraform resources and remote state operations required by the project
- GitHub Actions permissions explicitly defined in each workflow
- No inbound rules configured on the Terraform-managed security group
- Terraform state and local variable files excluded from Git tracking

## 6. Deployment Control

The deployment process separates planning and applying.

The CD Plan workflow creates a saved Terraform plan artifact. The CD Apply workflow requires a manual trigger and validates the plan run, repository, branch, confirmation value, and artifact before applying it.

The project uses a manually controlled deployment process. GitHub Free private repositories do not provide the native required-reviewer environment protection used for independent approval.

## 7. Architecture Summary

The architecture demonstrates a basic Terraform automation workflow using GitHub Actions, AWS IAM OIDC, and Amazon S3 remote state.

It provides automated validation, a separately triggered deployment plan, and a controlled apply workflow without requiring long-lived AWS credentials.

