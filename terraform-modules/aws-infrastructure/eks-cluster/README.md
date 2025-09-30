# EKS Cluster Module

Production-ready Amazon EKS (Elastic Kubernetes Service) cluster with security best practices and cost optimization.

## Overview

This module deploys a fully-configured EKS cluster with:
- Managed node groups with auto-scaling
- OIDC provider for IAM Roles for Service Accounts (IRSA)
- CloudWatch logging for control plane
- Security groups with least-privilege access
- Optional spot instances for cost savings
- Encryption at rest for secrets

## Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    VPC (Your existing)                  │
├─────────────────────────────────────────────────────────┤
│  EKS Control Plane                                      │
│  ├── API Server (public/private endpoints)              │
│  ├── etcd (encrypted with KMS)                         │
│  └── CloudWatch Logs                                   │
│                                                          │
│  Node Group (Managed)                                   │
│  ├── t3.medium × 2 (default)                           │
│  ├── Auto Scaling (1-4 nodes)                          │
│  ├── Spot instances (optional)                         │
│  └── Container runtime (containerd)                    │
│                                                          │
│  OIDC Provider                                          │
│  └── IAM Roles for Service Accounts (IRSA)            │
└─────────────────────────────────────────────────────────┘
```

## Cost Estimate

### Quick Demo (4 hours)
| Resource | Cost |
|----------|------|
| EKS Control Plane | $0.40 (4h × $0.10/hour) |
| Worker Nodes (t3.medium × 2) | $1.36 |
| EBS Volumes (20GB × 2) | $0.16 |
| Data Transfer | $0.20 |
| **Total** | **~$2.12** |

### POC (7 days)
| Resource | Cost |
|----------|------|
| EKS Control Plane | $16.80 |
| Worker Nodes (t3.medium × 2) | $48.00 |
| EBS Volumes | $2.80 |
| Data Transfer | $5.00 |
| **Total** | **~$72.60** |

### Production (Monthly)
| Resource | Cost |
|----------|------|
| EKS Control Plane | $73.00 |
| Worker Nodes (t3.medium × 4) | $96.00 |
| EBS Volumes | $8.00 |
| Data Transfer | $20.00 |
| ALB/NLB | $16.20 |
| **Total** | **~$213.20/month** |

**Cost Optimization**: Use spot instances to save up to 70% on node costs.

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform >= 1.5.0
- Existing VPC with at least 2 subnets (public or private)
- kubectl installed for cluster access

## Quick Deploy

```bash
# Clone repository
git clone https://github.com/DataScience-EngineeringExperts/dse-platform-templates.git
cd dse-platform-templates/terraform-modules/aws-infrastructure/eks-cluster/examples/quick-demo

# Initialize Terraform
terraform init

# Review plan
terraform plan

# Deploy
terraform apply -auto-approve

# Configure kubectl
aws eks update-kubeconfig --region us-east-1 --name demo-eks-cluster

# Verify
kubectl get nodes
```

## Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| cluster_name | Name of the EKS cluster | string | - | yes |
| kubernetes_version | Kubernetes version | string | "1.28" | no |
| environment | Environment name | string | "demo" | no |
| vpc_id | VPC ID where cluster will be deployed | string | - | yes |
| subnet_ids | List of subnet IDs | list(string) | - | yes |
| endpoint_private_access | Enable private API endpoint | bool | true | no |
| endpoint_public_access | Enable public API endpoint | bool | true | no |
| public_access_cidrs | CIDR blocks for public API access | list(string) | ["0.0.0.0/0"] | no |
| cluster_log_types | Control plane logging types | list(string) | ["api", "audit", "authenticator", "controllerManager", "scheduler"] | no |
| log_retention_days | CloudWatch log retention days | number | 7 | no |
| kms_key_arn | KMS key for encryption | string | "" | no |
| node_instance_types | Instance types for nodes | list(string) | ["t3.medium"] | no |
| node_desired_size | Desired number of nodes | number | 2 | no |
| node_max_size | Maximum number of nodes | number | 4 | no |
| node_min_size | Minimum number of nodes | number | 1 | no |
| use_spot_instances | Use spot instances | bool | false | no |
| enable_workstation_access | Enable workstation API access | bool | false | no |
| workstation_cidr_blocks | CIDR blocks for workstation access | list(string) | [] | no |
| tags | Map of tags | map(string) | {} | no |
| cost_center | Cost center for billing | string | "infrastructure" | no |

## Outputs

| Name | Description |
|------|-------------|
| cluster_id | EKS cluster name/ID |
| cluster_arn | EKS cluster ARN |
| cluster_endpoint | EKS cluster endpoint URL |
| cluster_security_group_id | Cluster security group ID |
| node_security_group_id | Node security group ID |
| cluster_iam_role_arn | Cluster IAM role ARN |
| node_iam_role_arn | Node IAM role ARN |
| cluster_certificate_authority_data | Cluster CA certificate |
| cluster_oidc_issuer_url | OIDC issuer URL |
| oidc_provider_arn | OIDC provider ARN |
| node_group_id | Node group ID |
| node_group_status | Node group status |
| cloudwatch_log_group_name | CloudWatch log group name |
| kubeconfig_command | kubectl configuration command |

## Examples

### Quick Demo (Cost: ~$2/4 hours)
```hcl
module "eks" {
  source = "../../"

  cluster_name       = "demo-eks-cluster"
  kubernetes_version = "1.28"
  environment        = "demo"
  vpc_id             = "vpc-xxxxx"
  subnet_ids         = ["subnet-xxxxx", "subnet-yyyyy"]

  node_instance_types  = ["t3.medium"]
  node_desired_size    = 2
  node_max_size        = 2
  node_min_size        = 1
  use_spot_instances   = true  # Save 70%

  log_retention_days = 1  # Minimize costs
  cluster_log_types  = ["api"]  # Only essential logs

  tags = {
    Purpose   = "Demo"
    AutoDestroy = "4h"
  }
}
```

### Production (Cost: ~$213/month)
```hcl
module "eks" {
  source = "../../"

  cluster_name       = "prod-eks-cluster"
  kubernetes_version = "1.28"
  environment        = "production"
  vpc_id             = "vpc-xxxxx"
  subnet_ids         = ["subnet-xxxxx", "subnet-yyyyy"]

  endpoint_private_access = true
  endpoint_public_access  = false  # Private-only for security

  node_instance_types = ["t3.large"]
  node_desired_size   = 4
  node_max_size       = 10
  node_min_size       = 2
  use_spot_instances  = false  # On-demand for stability

  kms_key_arn = "arn:aws:kms:us-east-1:xxx:key/xxx"  # Encryption

  log_retention_days = 30
  cluster_log_types  = ["api", "audit", "authenticator", "controllerManager", "scheduler"]

  tags = {
    Environment = "production"
    ManagedBy   = "Terraform"
    CostCenter  = "engineering"
  }
}
```

## Security Features

- **Encryption at Rest**: Secrets encrypted with KMS
- **Network Isolation**: Private API endpoint option
- **RBAC**: Kubernetes role-based access control
- **IRSA**: IAM roles for service accounts (no static credentials)
- **Audit Logging**: CloudWatch logs for compliance
- **Security Groups**: Least-privilege network access

## Post-Deployment Steps

1. **Configure kubectl**:
```bash
aws eks update-kubeconfig --region us-east-1 --name demo-eks-cluster
```

2. **Verify cluster**:
```bash
kubectl get nodes
kubectl get pods -A
```

3. **Install essential add-ons**:
```bash
# AWS Load Balancer Controller
kubectl apply -k "github.com/aws/eks-charts/stable/aws-load-balancer-controller//crds?ref=master"

# CoreDNS, kube-proxy (pre-installed)
kubectl get daemonset -n kube-system
```

4. **Deploy sample application**:
```bash
kubectl create deployment nginx --image=nginx
kubectl expose deployment nginx --port=80 --type=LoadBalancer
```

## Cleanup

```bash
# Destroy infrastructure
terraform destroy -auto-approve

# Verify cleanup
aws eks list-clusters
```

## Troubleshooting

### Nodes not joining cluster
```bash
# Check node group status
aws eks describe-nodegroup --cluster-name demo-eks-cluster --nodegroup-name demo-eks-cluster-node-group

# Check CloudWatch logs
aws logs tail /aws/eks/demo-eks-cluster/cluster --follow
```

### kubectl connection issues
```bash
# Update kubeconfig
aws eks update-kubeconfig --region us-east-1 --name demo-eks-cluster

# Test connection
kubectl cluster-info
```

## Support

- **Email**: ernest@thedataexperts.us
- **GitHub Issues**: https://github.com/DataScience-EngineeringExperts/dse-platform-templates/issues
- **Documentation**: https://thedataexperts.us/services/aws-infrastructure-solutions

## License

Apache License 2.0 - See [LICENSE](../../../LICENSE)