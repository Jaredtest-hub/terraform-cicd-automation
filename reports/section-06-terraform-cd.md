# Section 6 — Terraform CD with GitHub Actions

## Objective

Implement a manually controlled Terraform deployment workflow using GitHub Actions, AWS OIDC authentication, and a saved Terraform plan.

## Deployment workflow

1. Manually run the Terraform CD - Plan workflow.
2. Review the plan output and retain the successful workflow run ID.
3. Manually run Terraform CD - Apply, providing the plan run ID and entering `APPLY`.
4. The Apply workflow verifies the plan run, repository, branch, artifact, and commit.
5. The workflow downloads and applies the exact saved plan. It does not generate a new plan during Apply.

## Security and deployment controls

- AWS authentication uses GitHub OIDC; no long-lived AWS access keys are stored in GitHub.
- The Apply workflow requires an explicit `APPLY` confirmation.
- The plan must come from a successful CD Plan workflow on `main`.
- The plan commit must match the current `main` commit.
- The saved plan artifact is retained for one day.
- The repository is private on GitHub Free. Native GitHub Environment required reviewers are not available in this configuration, so the separate manual Plan and Apply workflows provide a human-controlled deployment step. This is not a native reviewer-approval gate.

## Test results

- CD Plan run: `47039242625`
- Terraform plan: no changes; infrastructure matched the configuration.
- CD Apply: succeeded using the saved plan.
- Apply result: 0 added, 0 changed, 0 destroyed.
- Local state verification: six expected resources listed.
- Local outputs: VPC, subnet, security group, and internet gateway IDs matched the Apply output.
- Final local `terraform plan`: no changes.

## Conclusion

The Terraform CD pipeline successfully authenticated to AWS using OIDC, validated and applied the reviewed saved plan, and completed without modifying or creating AWS resources.
