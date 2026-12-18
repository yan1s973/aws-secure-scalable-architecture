# Designing Secure, Scalable and Cost-Efficient Cloud Architectures on AWS

Companion code for **Study 01** of the *Technical Research Series 2026–2027* (independent technical research, not peer-reviewed).

A three-tier reference architecture in `eu-west-3` (Paris), across two Availability Zones:

- Application Load Balancer in public subnets (the only Internet-facing component)
- EC2 Auto Scaling group (2 to 6 instances, CPU target tracking) in private subnets
- RDS PostgreSQL Multi-AZ in isolated subnets, encrypted, TLS enforced
- S3 bucket (private, encrypted, versioned, TLS-only) reached through a VPC gateway endpoint
- IAM role with least privilege, IMDSv2, Session Manager instead of SSH, VPC Flow Logs

## Usage

```bash
cd terraform
terraform init
terraform validate
terraform plan

# Baseline: one NAT gateway per AZ
terraform apply

# Cost-optimised variant: a single shared NAT gateway
terraform apply -var="single_nat_gateway=true"

# Optional HTTPS listener
terraform apply -var="acm_certificate_arn=arn:aws:acm:eu-west-3:ACCOUNT:certificate/ID"

# Always clean up after the tests
terraform destroy
```

> **Cost warning.** This stack is not free-tier: NAT gateways, the ALB and RDS Multi-AZ are billed by the hour (about $0.29/hour for the baseline). Destroy it as soon as the tests are done.

## Test protocol

See section 4.4 of the study: exposure scan, access check, encryption check, load test (k6), zone-failure test, RDS forced failover, and cost check against the model.

## Lab-only settings to change for production

| File | Setting | Production value |
| --- | --- | --- |
| `database.tf` | `deletion_protection` | `true` |
| `database.tf` | `skip_final_snapshot` | `false` |
| `storage.tf` | `force_destroy` | `false` |
| `compute.tf` | `user_data` | your real application build |
| `variables.tf` | `acm_certificate_arn` | a valid certificate (HTTP only otherwise) |

## Layout

| File | Content |
| --- | --- |
| `versions.tf` | Terraform and provider versions, default tags |
| `variables.tf` | Region, AZs, sizing, cost-variant flag |
| `network.tf` | VPC, subnets, routes, NAT, S3 endpoint, flow logs |
| `security.tf` | Security groups, IAM role and policies |
| `compute.tf` | ALB, listeners, launch template, Auto Scaling |
| `database.tf` | RDS PostgreSQL Multi-AZ |
| `storage.tf` | S3 assets bucket |
| `outputs.tf` | ALB DNS name and other outputs |
