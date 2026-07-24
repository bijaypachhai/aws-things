variable "region" {
  type = string
  default = "ap-northeast-2"
}

variable "vpc_cidr" {
  type = string
  description = "CIDR block for the VPC"
  default = "10.2.0.0/16"
}

variable "subnet_cidr" {
  type = string
  description = "CIDR block for the subnet"
  default = "10.2.2.0/24"
}

variable "availability_zone" {
  type = string
  description = "Availability zone in the region"
  default = "ap-northeast-2b"
}

variable "mastervm_public_key" {
  type = string
  default = "ssh-rsa 4PZ... mastervm"
}

variable "workervm_public_key" {
  type = string
  default = "ssh-rsa 4J3buctV5... workervm"
}

variable "launch_template_id" {
  type = string
  description = "Id of Launch Template to create EC2 instance"
}