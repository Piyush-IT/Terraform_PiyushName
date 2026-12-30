locals {
  setup = "#!/bin/bash\nset -euxo pipefail\nuseradd --system --no-create-home appuser\n"
}

resource "aws_instance" "backend" {
  ami                    = data.aws_ssm_parameter.al2023.insecure_value
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.backend.id]
  iam_instance_profile   = aws_iam_instance_profile.ssm.name

  user_data = join("\n", [local.setup, templatefile("${path.module}/../scripts/user-data/backend.sh.tftpl", {
    app_py       = file("${path.module}/../app/backend/app.py")
    requirements = file("${path.module}/../app/backend/requirements.txt")
    backend_port = var.backend_port
  })])
  user_data_replace_on_change = true

  metadata_options {
    http_tokens = "required"
  }

  tags = { Name = "${var.project_name}-flask-backend" }

  depends_on = [aws_route_table_association.public]
}

resource "aws_instance" "frontend" {
  ami                    = data.aws_ssm_parameter.al2023.insecure_value
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.frontend.id]
  iam_instance_profile   = aws_iam_instance_profile.ssm.name

  # The frontend reaches Flask over the private IP, inside the VPC.
  user_data = join("\n", [local.setup, templatefile("${path.module}/../scripts/user-data/frontend.sh.tftpl", {
    server_js     = file("${path.module}/../app/frontend/server.js")
    package_json  = file("${path.module}/../app/frontend/package.json")
    frontend_port = var.frontend_port
    backend_url   = "http://${aws_instance.backend.private_ip}:${var.backend_port}"
  })])
  user_data_replace_on_change = true

  metadata_options {
    http_tokens = "required"
  }

  tags = { Name = "${var.project_name}-express-frontend" }

  depends_on = [aws_route_table_association.public]
}
