locals {
  services = {
	"ec2messages": {
      "name": "com.amazonaws.ap-south-1.ec2messages"
	},
	"ssm": {
      "name": "com.amazonaws.ap-south-1.ssm"
	},
	"ssmmessages": {
      "name": "com.amazonaws.ap-south-1.ssmmessages"
	}
  }
}

resource "aws_vpc" "gluster_vpc" {
  cidr_block	= var.vpc_cidr
  region =  var.region
  enable_dns_support	= true
  enable_dns_hostnames	= true
  tags = {
      environment = "test"
  }
}

resource "aws_subnet" "gluster_subnet" {
  vpc_id = aws_vpc.gluster_vpc.id
  cidr_block = var.subnet_cidr
  availability_zone = var.availability_zone
  map_public_ip_on_launch = false
  tags = {
	environment = "test"
  }
}

resource "aws_security_group" "gluster_sg" {
  name = "gluster-securitygroup"
  vpc_id = aws_vpc.gluster_vpc.id
}

resource "aws_vpc_security_group_ingress_rule" "gluster_sg_ingress_rule" {
  security_group_id = aws_security_group.gluster_sg.id
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = -1
}

resource "aws_vpc_security_group_egress_rule" "gluster_sg_egress_rule" {
  security_group_id = aws_security_group.gluster_sg.id
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = -1
}

resource "aws_internet_gateway" "gluster_igw" {
  vpc_id = aws_vpc.gluster_vpc.id
  tags = {
	environment = "test"
  }
}

resource "aws_route_table" "gluster_public_route" {
  vpc_id = aws_vpc.gluster_vpc.id
  route {
	cidr_block = "0.0.0.0/0"
	gateway_id = aws_internet_gateway.gluster_igw.id
  }
  route {
	cidr_block = "10.2.0.0/16"
	gateway_id = "local"
  }
  
  tags = {
	environment = "test"
  }
}

resource "aws_route_table_association" "gluster_public_route_assoc" {
  subnet_id = aws_subnet.gluster_subnet.id
  route_table_id = aws_route_table.gluster_public_route.id
}

resource "aws_key_pair" "mastervmkey" {
  key_name = "mastervmkey.pub"
  public_key = var.mastervm_public_key
}

resource "aws_key_pair" "workervmkey" {
  key_name = "workervmkey.pub"
  public_key = var.workervm_public_key
}

resource "aws_instance" "mastervm" {
  subnet_id = aws_subnet.gluster_subnet.id
  vpc_security_group_ids = [aws_security_group.gluster_sg.id]
  launch_template {
    id = var.launch_template_id
    version = 1
  }
  associate_public_ip_address = true
  instance_type = "c7i-flex.large"
  key_name = aws_key_pair.mastervmkey.key_name
  source_dest_check = false
}

resource "aws_instance" "workervm" {
  count = 2
  subnet_id = aws_subnet.gluster_subnet.id
  vpc_security_group_ids = [aws_security_group.gluster_sg.id]
  launch_template {
    id = var.launch_template_id
    version = 1
  }
  associate_public_ip_address = true
  instance_type = "c7i-flex.large"
  key_name = aws_key_pair.workervmkey.key_name
  source_dest_check = false
}