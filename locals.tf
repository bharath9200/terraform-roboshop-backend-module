locals {
  sg_id = data.aws_ssm_parameter.sg_id.value

  vpc_id = data.aws_ssm_parameter.vpc_id.value
  ami_id = data.aws_ami.main.id
  private_subnet = split("," , data.aws_ssm_parameter.private_subnet.value)[0]
  #database_subnet = split("," , data.aws_ssm_parameter.database_subnets.value)[0]
  private_subnets = split("," , data.aws_ssm_parameter.private_subnet_ids.value)
  backend_alb_listener_arn = data.aws_ssm_parameter.aws_lb_listener_backend_arn.value
  frontend_alb_listener_arn = data.aws_ssm_parameter.aws_lb_listener_frontend_arn.value

  azs = slice(data.aws_availability_zones.available.names, 0, 2)

  env_name = "${var.project}-${var.env}"
  tags = {
    Environment = var.env
    Project     = var.project
  }
}