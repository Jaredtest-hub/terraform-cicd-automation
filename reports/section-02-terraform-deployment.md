# Section 2 - Terraform Infrastructure Deployment

## Objective
Build and deploy a basic AWS network infrastructure using Terraform.

## AWS Environment
- Region: ap-southeast-2
- Project: jared-cicd-lab
- VPC CIDR: 10.50.0.0/16
- Public subnet CIDR: 10.50.1.0/24
- Availability Zone: ap-southeast-2a

## Resources Created
| Resource | AWS ID |
|---|---|
| VPC | vpc-07a3b9fc3d30fa19b |
| Public Subnet | subnet-0cbaff84279ab8a60 |
| Internet Gateway | igw-0ea3aa39a46fc17c0 |
| Route Table | rtb-0595805598bac0b71 |
| Route Table Association | rtbassoc-042432026c187846d |
| Security Group | sg-00a0f0dcf5433cfc5 |

## Terraform Validation
- terraform init: Successful
- terraform fmt: Successful
- terraform validate: Successful
- terraform plan: 6 to add, 0 to change, 0 to destroy
- terraform apply: Successful
- terraform state list: Confirmed all 6 resources
- terraform output: Confirmed expected outputs

## Security and Cost Considerations
- No EC2 instances or NAT Gateways were deployed.
- Security group has no inbound rules.
- Outbound traffic is allowed.
- Infrastructure uses a single public subnet.

## Result
Successfully deployed and verified the AWS network infrastructure using Terraform. Terraform state is currently stored locally.

## Next Section
Configure an S3 remote backend for Terraform state management.
