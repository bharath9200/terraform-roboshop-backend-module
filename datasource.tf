
data "aws_ssm_parameter" "sg_id" {
  name = "/${var.project}/${var.env}/${var.products}_sg"
}

data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/${var.env}/vpc_id"
}

data "aws_ssm_parameter" "aws_lb_listener_backend_arn" {
  name = "/${var.project}/${var.env}/aws_lb_listener_backend_arn"
}
data "aws_ssm_parameter" "private_subnet" {
  name = "/${var.project}/${var.env}/private_subnet_ids"
}

data "aws_ssm_parameter" "aws_lb_listener_frontend_arn" {
  name = "/${var.project}/${var.env}/aws_lb_listener_frontend_https_arn"
}


data "aws_availability_zones" "available" {
  state = "available"
}


data "aws_ami" "main" {
  most_recent = true

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["973714476881"] # Canonical
}