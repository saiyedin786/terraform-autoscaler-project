########################################
# AWS
########################################

variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-south-1"
}

########################################
# Project
########################################

variable "project_name" {
  description = "Project Name"
  type        = string
  default     = "eks-ha-app"
}

variable "environment" {
  description = "Environment Name"
  type        = string
  default     = "dev"
}

########################################
# Networking
########################################

variable "vpc_cidr" {
  description = "VPC CIDR Block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  description = "Public Subnets"

  type = list(string)

  default = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]
}

variable "private_subnets" {
  description = "Private Subnets"

  type = list(string)

  default = [
    "10.0.11.0/24",
    "10.0.12.0/24"
  ]
}

variable "availability_zones" {

  description = "Availability Zones"

  type = list(string)

  default = [
    "ap-south-1a",
    "ap-south-1b"
  ]
}

########################################
# EKS
########################################

variable "cluster_name" {
  description = "EKS Cluster Name"
  type        = string
  default     = "ha-eks-cluster"
}

variable "kubernetes_version" {
  description = "EKS Version"
  type        = string
  default     = "1.31"
}

########################################
# Node Group
########################################

variable "instance_type" {
  description = "Worker Node Instance Type"
  type        = string
  default     = "t3.medium"
}

variable "desired_capacity" {
  description = "Desired Node Count"
  type        = number
  default     = 2
}

variable "min_capacity" {
  description = "Minimum Node Count"
  type        = number
  default     = 2
}

variable "max_capacity" {
  description = "Maximum Node Count"
  type        = number
  default     = 5
}

variable "disk_size" {
  description = "Worker Node Disk Size"
  type        = number
  default     = 20
}

########################################
# Common Tags
########################################

variable "tags" {

  description = "Common Tags"

  type = map(string)

  default = {
    Project     = "eks-ha-app"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}