resource "aws_ecr_repository" "app" {
  for_each = toset(["backend", "frontend"])

  name         = "${var.project_name}-${each.key}"
  force_delete = true # lets "terraform destroy" remove repos that hold images

  image_scanning_configuration {
    scan_on_push = true
  }
}
