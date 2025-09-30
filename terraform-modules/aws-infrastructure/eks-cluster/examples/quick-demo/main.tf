# Quick Demo EKS Cluster
# Cost: ~$2 for 4 hours
# Purpose: Sales demonstrations and quick POCs

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Environment = "demo"
      ManagedBy   = "Terraform"
      Purpose     = "QuickDemo"
      AutoDestroy = "4h"
      CostCenter  = "sales-demo"
    }
  }
}

# Use default VPC for quick demos
data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# EKS Cluster
module "eks" {
  source = "../../"

  cluster_name       = var.cluster_name
  kubernetes_version = "1.28"
  environment        = "demo"
  vpc_id             = data.aws_vpc.default.id
  subnet_ids         = data.aws_subnets.default.ids

  # Cost optimization settings
  node_instance_types = ["t3.medium"]
  node_desired_size   = 2
  node_max_size       = 2
  node_min_size       = 1
  use_spot_instances  = true # Save 70% on compute costs

  # Minimal logging to reduce costs
  log_retention_days = 1
  cluster_log_types  = ["api"] # Only essential logs

  # Public access for demos
  endpoint_private_access = false
  endpoint_public_access  = true
  public_access_cidrs     = ["0.0.0.0/0"]

  tags = {
    Demo     = "true"
    Duration = "4h"
  }
}

# Output cluster access information
output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_id
}

output "configure_kubectl" {
  description = "Command to configure kubectl"
  value       = module.eks.kubeconfig_command
}

output "estimated_cost_per_hour" {
  description = "Estimated cost per hour"
  value       = "$0.53/hour (EKS $0.10 + Nodes $0.34 + Storage $0.04 + Network $0.05)"
}

output "estimated_total_cost_4h" {
  description = "Estimated total cost for 4 hours"
  value       = "~$2.12"
}