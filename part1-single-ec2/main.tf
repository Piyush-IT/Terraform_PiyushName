locals {
  setup = "#!/bin/bash\nset -euxo pipefail\nuseradd --system --no-create-home appuser\n"

  backend_script = templatefile("${path.module}/../scripts/user-data/backend.sh.tftpl", {
    app_py       = file("${path.module}/../app/backend/app.py")
    requirements = file("${path.module}/../app/backend/requirements.txt")
    backend_port = var.backend_port
  })

  frontend_script = templatefile("${path.module}/../scripts/user-data/frontend.sh.tftpl", {
    server_js     = file("${path.module}/../app/frontend/server.js")
    package_json  = file("${path.module}/../app/frontend/package.json")
    frontend_port = var.frontend_port
    backend_url   = "http://127.0.0.1:${var.backend_port}"
  })
}

resource "aws_security_group" "app" {
  name        = "${var.project_name}-sg"
  description = "Public access to Flask and Express"
  vpc_id      = aws_vpc.main.id
}

resource "aws_vpc_security_group_ingress_rule" "app" {
  for_each = {
    frontend = var.frontend_port
    backend  = var.backend_port
  }

  security_group_id = aws_security_group.app.id
  description       = "${each.key} from the internet"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = each.value
  to_port           = each.value
}

resource "aws_vpc_security_group_egress_rule" "app" {
  security_group_id = aws_security_group.app.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_instance" "app" {
  ami                    = data.aws_ssm_parameter.al2023.insecure_value
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.app.id]
  iam_instance_profile   = aws_iam_instance_profile.ssm.name

  user_data                   = join("\n", [local.setup, local.backend_script, local.frontend_script])
  user_data_replace_on_change = true

  metadata_options {
    http_tokens = "required"
  }

  tags = { Name = "${var.project_name}-flask-express" }

  depends_on = [aws_route_table_association.public]
}
