variable "aws_region" {
  type = string
  description = "AWS Region where resources should be deployed"
  default = "ap-south-1"
}

variable "vpc_id" {
  type = string
  description = "Id of the Existing VPC where Private RDS instance resides"
}

variable "subnet_id" {
  type = string
  description = "Id of the Subnet"
}

variable "security_group_id" {
  type = string
  description = "Id of the security group"
}

variable "pc_endpoints_security_group_id" {
  type = string
  description = "Id of Security Group for VPC Endpoint: Allow 443 Ingress and all ports on Egress"
}

variable "launch_template_id" {
  type = string
  description = "Id of the Launch Template"
  default = "lt-016b13334795e282c"
}

variable "launch_template_version" {
  type = number
  description = "Version of the Launch Template"
  default = 1
}

variable "instance_type" {
  type = string
  description = "Type of EC2 instance"
  default = "t3.small"

  validation {
    condition     = contains(["t3.small", "c7i-flex.large", "m7i-flex.large"], var.instance_type)
    error_message = "Valid values for var: instance_type are (t3.small 2GB, c7i-flex.large 4GB, m7i-flex.large 8GB)."
  } 
}

variable "private_subnets_id" {
  type = list(string)
  description = "List of Private Subnets Id to deploy VPC Endpoints"
}

variable "private_route_tables_id" {
  type = list(string)
  description = "List of Private Route Tables Id for VPC Endpoint"
}