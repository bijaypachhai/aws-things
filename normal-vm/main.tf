#VPC
resource "aws_vpc" "bookapp_vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_support = true
  enable_dns_hostnames = true
}

resource "aws_subnet" "bookapp_public_subnet_A" {
  vpc_id     = aws_vpc.bookapp_vpc.id
  cidr_block = var.public_subnet_A_CIDR
  availability_zone = "${var.vpc_region}a"
  map_public_ip_on_launch = true
}

resource "aws_subnet" "bookapp_public_subnet_B" {
  vpc_id     = aws_vpc.bookapp_vpc.id
  cidr_block = var.public_subnet_B_CIDR
  availability_zone = "${var.vpc_region}b"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "bookapp_ig" {
  vpc_id = aws_vpc.bookapp_vpc.id
}

resource "aws_route_table" "public_route" {
  vpc_id = aws_vpc.bookapp_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.bookapp_ig.id
  }
}

resource "aws_route_table_association" "public_assoc_A" {
  subnet_id      = aws_subnet.bookapp_public_subnet_A.id
  route_table_id = aws_route_table.public_route.id
}

resource "aws_route_table_association" "public_assoc_B" {
  subnet_id      = aws_subnet.bookapp_public_subnet_B.id
  route_table_id = aws_route_table.public_route.id
}

resource "aws_security_group" "vpc_sg" {
  name   = "vpc-security_group"
  vpc_id = aws_vpc.bookapp_vpc.id

  ingress {
    from_port        = 80
    to_port          = 80
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"] 
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = [var.vpc_cidr] 
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
}


resource "aws_key_pair" "ssh_keypair" {
  key_name = "keypair-${var.keypair_name}"
  public_key = var.public_key
}

resource "aws_instance" "instance" {

  subnet_id = aws_subnet.bookapp_public_subnet_B.id
  vpc_security_group_ids = [aws_security_group.vpc_sg.id]

  launch_template {
    id = var.launch_template_id
    version = var.launch_template_version
  }

  key_name = "keypair-${var.keypair_name}"

  associate_public_ip_address = true

  instance_type = "c7i-flex.large"
  source_dest_check = false

  root_block_device {
    volume_size = 32
    volume_type = "gp3"
  }

  user_data = file("./setup.sh")

  # user_data = <<EOF
  # sudo yum update && sudo yum install postgresql16 -y
  # EOF
}