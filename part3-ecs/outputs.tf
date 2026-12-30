output "ecr_repository_urls" {
  value = { for name, repo in aws_ecr_repository.app : name => repo.repository_url }
}

output "frontend_url" {
  value = "http://${aws_lb.main.dns_name}/"
}

output "backend_url" {
  value = "http://${aws_lb.main.dns_name}/api"
}

output "ecs_cluster" {
  value = aws_ecs_cluster.main.name
}
