

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "cinesphere-cluster"
}

variable "ecr_repo_name" {
  description = "ECR repository name"
  type        = string
  default     = "cinesphere-repo"
}

variable "scan_images" {
  type    = bool
  default = true
}


variable "environment_name" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "cinesphere"
}

variable "flow_log_name" {
  description = "Flow Log name"
  type        = string
  default     = "cinesphere-vpc-flow-log"
}