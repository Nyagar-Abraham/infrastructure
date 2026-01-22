module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = var.cluster_name
  kubernetes_version = "1.33"

  # Optional
  endpoint_public_access = true


  # Optional: Adds the current caller identity as an administrator via cluster access entry
  enable_cluster_creator_admin_permissions = true

  compute_config = {
    enabled    = true
    node_pools = ["general-purpose"]
  }

  vpc_id     = module.vpc.vpc_id
  depends_on = [module.vpc]
  # These subnets must be private and must not contain any public subnets
  # (i.e. they must not have `map_public_ip_on_launch` set to `true`)
  subnet_ids = module.vpc.private_subnets


  # Optional: Cluster Access Entry
  # access_entries = {
  #   # One access entry with a policy associated
  #   example = {
  #     principal_arn = "arn:aws:iam::123456789012:role/something"
  #
  #     policy_associations = {
  #       example = {
  #         policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSViewPolicy"
  #         access_scope = {
  #           namespaces = ["default"]
  #           type       = "namespace"
  #         }
  #       }
  #     }
  #   }
  # }

  tags = {
    Environment = "${var.environment_name}"
    Terraform   = "true"
  }
}