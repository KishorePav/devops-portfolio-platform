variable "aws_region" {
  description = "AWS region for the platform"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name used for resource naming"
  type        = string
  default     = "devops-portfolio"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "environment must be dev, stage, or prod"
  }
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version"
  type        = string
  default     = "1.35"
}
