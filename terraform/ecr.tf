module "ecr" {
  source = "terraform-aws-modules/ecr/aws"

  repository_name = var.ecr_repo_name
  repository_type = "private"

  repository_read_write_access_arns = ["arn:aws:iam::869935099753:user/Movie-App-Admin"]
  repository_lifecycle_policy = jsonencode({
    rules = [
      {
        rulePriority = 1,
        description  = "Keep last 30 images",
        selection = {
          tagStatus     = "tagged",
          tagPrefixList = ["*"],
          countType     = "imageCountMoreThan",
          countNumber   = 30
        },
        action = {
          type = "expire"
        }
      }
    ]
  })

  repository_image_scan_on_push = provider::assert::true(var.scan_images)

  tags = {
    Terraform   = "true"
    Environment = "${var.environment}"
  }
}