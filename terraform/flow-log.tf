module "flow_log" {
  source = "terraform-aws-modules/vpc/aws//modules/flow-log"

  name   = var.flow_log_name
  vpc_id = module.vpc.vpc_id

  tags = {
    Environment = var.environment_name
  }
}