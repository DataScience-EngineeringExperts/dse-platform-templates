# Quick Demo - EKS Cluster

Cost-optimized EKS cluster for 4-hour sales demonstrations.

## Cost Breakdown

**Total: ~$2.12 for 4 hours**

| Resource | Cost |
|----------|------|
| EKS Control Plane | $0.40 (4h × $0.10/hour) |
| Worker Nodes (t3.medium × 2, spot) | $1.36 |
| EBS Volumes (20GB × 2) | $0.16 |
| Data Transfer | $0.20 |

## Quick Deploy

```bash
# 1. Initialize
terraform init

# 2. Deploy (takes ~10 minutes)
terraform apply -auto-approve

# 3. Configure kubectl
aws eks update-kubeconfig --region us-east-1 --name demo-eks-cluster

# 4. Verify
kubectl get nodes

# 5. Deploy sample app
kubectl create deployment nginx --image=nginx
kubectl expose deployment nginx --port=80 --type=LoadBalancer

# 6. Clean up after demo
terraform destroy -auto-approve
```

## Cost Optimization Features

- **Spot Instances**: 70% cheaper than on-demand
- **Minimal Logging**: 1 day retention, API logs only
- **Right-sized Nodes**: t3.medium (2 vCPU, 4GB RAM)
- **Auto-destroy Tags**: Reminder to tear down after 4 hours

## What You Get

- Fully functional Kubernetes cluster
- 2 worker nodes with auto-scaling
- Public API endpoint for easy access
- Sample applications can be deployed
- Perfect for live demonstrations

## Cleanup Reminder

**IMPORTANT**: Remember to destroy after demo to avoid ongoing charges.

```bash
terraform destroy -auto-approve
```

Set a timer for 4 hours or use AWS Budget alerts.