variable "aws_region" {
  description = "AWS region for demo deployment"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "Name of the EKS demo cluster"
  type        = string
  default     = "demo-eks-cluster"
}