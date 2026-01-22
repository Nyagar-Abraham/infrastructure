# VPC
output "name" {
  value       = module.vpc.name
  description = "VPC Name"
}

output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "VPC ID"
}

output "azs" {
  value       = module.vpc.azs
  description = "Availability Zones"
}

output "igw_id" {
  value       = module.vpc.igw_id
  description = "IGW ID"
}

output "private_subnets" {
  value       = module.vpc.private_subnets
  description = "Private Subnet IDs"
}

output "public_subnets" {
  value       = module.vpc.public_subnets
  description = "Public Subnet IDs"
}

# EKS
output "cluster_id" {
  value       = module.eks.cluster_id
  description = "EKS Cluster ID"
}

output "cluster_endpoint" {
  value       = module.eks.cluster_endpoint
  description = "EKS Cluster Endpoint"
}

output "cluster_certificate_authority_data" {
  value       = module.eks.cluster_certificate_authority_data
  description = "EKS Cluster Certificate Authority Data"
}

output "access_entries" {
  value       = module.eks.access_entries
  description = "EKS Cluster Access Entries"
}
