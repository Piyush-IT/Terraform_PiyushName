output "public_ip" {
  value = aws_instance.app.public_ip
}

output "frontend_url" {
  value = "http://${aws_instance.app.public_ip}:${var.frontend_port}"
}

output "backend_url" {
  value = "http://${aws_instance.app.public_ip}:${var.backend_port}"
}
