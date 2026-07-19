#############################################
# AWS Region
#############################################

output "aws_region" {
  description = "AWS Region"
  value       = var.aws_region
}

#############################################
# VPC
#############################################

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

#############################################
# Public Subnets
#############################################

output "public_subnet_ids" {
  description = "Public Subnet IDs"

  value = [
    aws_subnet.public_1.id,
    aws_subnet.public_2.id
  ]
}

#############################################
# Private Subnets
#############################################

output "private_subnet_ids" {
  description = "Private Subnet IDs"

  value = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ]
}

#############################################
# Internet Gateway
#############################################

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.igw.id
}

#############################################
# NAT Gateway
#############################################

output "nat_gateway_id" {
  description = "NAT Gateway ID"
  value       = aws_nat_gateway.nat.id
}

#############################################
# EKS Cluster
#############################################

output "cluster_name" {
  description = "EKS Cluster Name"
  value       = aws_eks_cluster.eks.name
}

output "cluster_arn" {
  description = "EKS Cluster ARN"
  value       = aws_eks_cluster.eks.arn
}

output "cluster_endpoint" {
  description = "EKS Cluster Endpoint"
  value       = aws_eks_cluster.eks.endpoint
}

output "cluster_version" {
  description = "Kubernetes Version"
  value       = aws_eks_cluster.eks.version
}

#############################################
# OIDC
#############################################

output "oidc_provider_arn" {
  description = "OIDC Provider ARN"
  value       = aws_iam_openid_connect_provider.eks.arn
}

output "oidc_provider_url" {
  description = "OIDC Provider URL"
  value       = aws_iam_openid_connect_provider.eks.url
}

#############################################
# Managed Node Group
#############################################

output "node_group_name" {
  description = "Managed Node Group"
  value       = aws_eks_node_group.main.node_group_name
}

output "node_group_status" {
  description = "Managed Node Group Status"
  value       = aws_eks_node_group.main.status
}

#############################################
# IAM Roles
#############################################

output "cluster_role_arn" {
  description = "Cluster IAM Role"
  value       = aws_iam_role.eks_cluster_role.arn
}

output "node_role_arn" {
  description = "Worker Node IAM Role"
  value       = aws_iam_role.node_group_role.arn
}

#############################################
# kubectl Configuration
#############################################

output "configure_kubectl" {
  description = "Run this command to configure kubectl"

  value = "aws eks update-kubeconfig --region ${var.aws_region} --name ${aws_eks_cluster.eks.name}"
}

#############################################
# Cluster Autoscaler
#############################################

output "cluster_autoscaler_tags" {
  description = "Tags required by Cluster Autoscaler"

  value = {
    enabled = "k8s.io/cluster-autoscaler/enabled=true"
    cluster = "k8s.io/cluster-autoscaler/${var.cluster_name}=owned"
  }
}

#############################################
# Amazon ECR
#############################################

output "ecr_repository_name" {
  value = aws_ecr_repository.app.name
}

output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}