

module "alb_sg" {
  source = "terraform-aws-modules/security-group/aws"


  name                      = "alb-sg"
  description               = "Security group for the eks cluster load-balancer"
  computed_vpc_id           = module.vpc.vpc_id
  number_of_computed_vpc_id = 1

  ingress_cidr_blocks = ["0.0.0.0/0"]
  ingress_rules       = ["https-443-tcp", "https-443-tcp"]

  computed_egress_with_cidr_blocks = [
    {
      from_port   = 10
      to_port     = 20
      protocol    = 6
      description = "Service name"
      cidr_blocks = module.vpc.vpc_cidr_block
    },
  ]
  number_of_computed_egress_with_cidr_blocks = 1
}


module "mongodb_sg" {
  source = "terraform-aws-modules/security-group/aws"


  name                      = "mongodb-sg"
  description               = "Security group for the mongodb service to allow access from eks cluster node security-group"
  computed_vpc_id           = module.vpc.vpc_id
  number_of_computed_vpc_id = 1

  computed_ingress_with_source_security_group_id = [
    {
      from_port                = 27017
      to_port                  = 27017
      protocol                 = "tcp"
      source_security_group_id = module.eks.node_security_group_id
    },
  ]

  number_of_computed_ingress_with_source_security_group_id = 1
}


# resource "aws_security_group" "alb" {
#   name_prefix = "cinesphere-alb-"
#   vpc_id      = module.vpc.vpc_id
#
#   ingress {
#     from_port   = 80
#     to_port     = 80
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#
#   ingress {
#     from_port   = 443
#     to_port     = 443
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#
#   egress {
#     from_port   = 3000
#     to_port     = 3000
#     protocol    = "tcp"
#     cidr_blocks = [module.vpc.vpc_cidr_block]
#   }
# }
#
# resource "aws_security_group" "mongodb" {
#   name_prefix = "cinesphere-mongodb-"
#   vpc_id      = module.vpc.vpc_id
#
#   ingress {
#     from_port       = 27017
#     to_port         = 27017
#     protocol        = "tcp"
#     security_groups = [module.eks.node_security_group_id]
#   }
# }
