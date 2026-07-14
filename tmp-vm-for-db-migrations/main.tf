locals {
  services = {
	"ec2messages": {
		"name": "com.amazonaws.${var.aws_region}.ec2messages"
	},
	"ssm": {
		"name": "com.amazonaws.${var.aws_region}.ssm"
	},
	"ssmmessages": {
		"name": "com.amazonaws.${var.aws_region}.ssmmessages"
	}
  }
}

resource "aws_iam_role" "temp_ssm_role" {
  name = "tempssm-role"
  assume_role_policy = jsonencode({
	Version = "2012-10-17",
	Statement = [
		{
		Effect = "Allow",
		Principal = {
			Service = "ec2.amazonaws.com"
		},
		Action = "sts:AssumeRole"
	},
	]
  })
}

resource "aws_iam_role_policy_attachment" "ssm_core" {
  role = aws_iam_role.temp_ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ssm_instance_profile" {
  name = "tempssm-instance-profile"
  role = aws_iam_role.temp_ssm_role.name
}

resource "aws_instance" "tempvm" {
  subnet_id = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]

  launch_template {
    id = var.launch_template_id
    version = var.launch_template_version
  }
  associate_public_ip_address = false

  iam_instance_profile = aws_iam_instance_profile.ssm_instance_profile.name

  instance_type = var.instance_type
  source_dest_check = false

  user_data = <<EOF
  sudo yum update && sudo yum install postgresql16 -y
  EOF
}

## VPC ENDPOINTS TO ACCESS AWS SYSTEM MANAGER SESSION MANAGER PRIVATELY

resource "aws_vpc_endpoint" "ssm_endpoint" {
  for_each = local.services

  vpc_id = var.vpc_id
  service_name = each.value.name
  vpc_endpoint_type = "Interface"
  security_group_ids = [var.vpc_endpoints_security_group_id]
  private_dns_enabled = true
  ip_address_type = "ipv4"
  subnet_ids = var.private_subnets_id
}

resource "aws_vpc_endpoint" "s3_endpoint" {
  vpc_id = var.vpc_id
  service_name = "com.amazonaws.${var.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  private_dns_enabled = false
  route_table_ids = var.private_route_tables_id
}