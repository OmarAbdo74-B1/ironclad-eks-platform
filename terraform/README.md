# Terraform

| Stack | Lifetime | Contents |
| --- | --- | --- |
| `bootstrap/` | Permanent, never destroyed | S3 state bucket, ECR repositories, Jenkins ECR push user |
| `aws/` | Created and destroyed each session | VPC, NAT, EKS, IRSA roles, Velero bucket, WAF, optional RDS |

## Modules

| Module | Purpose |
| --- | --- |
| `vpc` | 2 AZs, public, private and isolated subnets, S3 gateway endpoint, NAT instance (default) or NAT gateway |
| `eks` | Cluster with API access entries, managed node group, VPC CNI with NetworkPolicy enforcement, EBS CSI driver, OIDC |
| `irsa-role` | IAM role assumable by one Kubernetes service account |
| `alb-controller` | IRSA role for the AWS Load Balancer Controller, policy pinned to v3.6.2 |
| `velero` | Backup bucket and IRSA role for Velero |
| `waf` | Regional Web ACL with AWS managed rules and a rate limit |
| `rds` | PostgreSQL in isolated subnets, password generated and stored in SSM |

## Cost choices for the AWS Free plan

- Node types limited to Free plan eligible types (`m7i-flex.large` by default).
- NAT instance on `t3.micro` instead of a NAT gateway (`nat_mode = "gateway"` switches back).
- Control plane logging, WAF logging and RDS are off by default.
- RDS is single AZ; `multi_az = true` is one variable away.

## Order

```bash
cd bootstrap && terraform init && terraform apply
cd ../aws && terraform init && terraform apply
aws eks update-kubeconfig --region us-east-1 --name ironclad-eks
terraform destroy
```

`bootstrap` is never destroyed. `aws` is destroyed at the end of every session.
