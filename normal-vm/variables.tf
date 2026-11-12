variable "vpc_cidr" {
  type = string
  description = "CIDR Block for VPC"
  default = "10.10.0.0/16"
}

variable "vpc_region" {
  type = string
  description = "Region for AWS VPC"
  default = "ap-northeast-2"
}

variable "public_subnet_A_CIDR" {
  type = string
  description = "CIDR block for Subnet"
  default = "10.10.1.0/24"
} 

variable "public_subnet_B_CIDR" {
  type = string
  description = "CIDR block for subnet"
  default = "10.10.2.0/24"
}

variable "launch_template_id" {
  type = string
}

variable "launch_template_version" {
  type = number
  default = 1
}

variable "keypair_name" {
  type = string
  default = "key-aws"
}

variable "public_key" {
  type = string
  default = "ssh-rsa A......"
}