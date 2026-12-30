output "frontend_url" {
  value = "http://${aws_instance.frontend.public_ip}:${var.frontend_port}"
}

output "backend_url" {
  value = "http://${aws_instance.backend.public_ip}:${var.backend_port}"
}

output "backend_private_ip" {
  value = aws_instance.backend.private_ip
}
