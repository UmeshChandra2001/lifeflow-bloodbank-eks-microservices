#################################################
# VPC
#################################################

resource "aws_vpc" "BB_VPC" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name
  }
}

#################################################
# SUBNETS
#################################################

resource "aws_subnet" "BB_PUB_SUBNET_1" {
  vpc_id                  = aws_vpc.BB_VPC.id
  cidr_block              = var.pub_subnet_cidr_1
  map_public_ip_on_launch = true
  availability_zone       = var.pub_subnet_az_1

  tags = {
    Name                     = "${var.vpc_name}-pub-subnet-1"
    "kubernetes.io/role/elb" = "1"
  }
}

resource "aws_subnet" "BB_PUB_SUBNET_2" {
  vpc_id                  = aws_vpc.BB_VPC.id
  cidr_block              = var.pub_subnet_cidr_2
  map_public_ip_on_launch = true
  availability_zone       = var.pub_subnet_az_2

  tags = {
    Name                     = "${var.vpc_name}-pub-subnet-2"
    "kubernetes.io/role/elb" = "1"
  }
}

resource "aws_subnet" "BB_PRIV_SUBNET_1" {
  vpc_id            = aws_vpc.BB_VPC.id
  cidr_block        = var.priv_subnet_cidr_1
  availability_zone = var.priv_subnet_az_1

  tags = {
    Name                              = "${var.vpc_name}-priv-subnet-1"
    "kubernetes.io/role/internal-elb" = "1"
  }
}

resource "aws_subnet" "BB_PRIV_SUBNET_2" {
  vpc_id            = aws_vpc.BB_VPC.id
  cidr_block        = var.priv_subnet_cidr_2
  availability_zone = var.priv_subnet_az_2

  tags = {
    Name                              = "${var.vpc_name}-priv-subnet-2"
    "kubernetes.io/role/internal-elb" = "1"
  }
}

#################################################
# GATEWAYS (IGW + Private NAT, no EIP)
#################################################

resource "aws_internet_gateway" "BB_IGW" {
  vpc_id = aws_vpc.BB_VPC.id

  tags = {
    Name = "${var.vpc_name}-igw"
  }
}

resource "aws_eip" "BB_NAT_EIP" {
  domain = "vpc"

  tags = {
    Name = "${var.vpc_name}-nat-eip"
  }
}

resource "aws_nat_gateway" "BB_NAT_GW" {
  allocation_id     = aws_eip.BB_NAT_EIP.id
  subnet_id         = aws_subnet.BB_PUB_SUBNET_1.id
  connectivity_type = "public"

  tags = {
    Name = "${var.vpc_name}-nat-gw"
  }

  depends_on = [aws_internet_gateway.BB_IGW]
}

#################################################
# ROUTE TABLES
#################################################

resource "aws_route_table" "BB_PUB_RT" {
  vpc_id = aws_vpc.BB_VPC.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.BB_IGW.id
  }

  tags = {
    Name = "${var.vpc_name}-pub-rt"
  }
}

resource "aws_route_table_association" "BB_PUB_RT_ASSOC_1" {
  subnet_id      = aws_subnet.BB_PUB_SUBNET_1.id
  route_table_id = aws_route_table.BB_PUB_RT.id
}

resource "aws_route_table_association" "BB_PUB_RT_ASSOC_2" {
  subnet_id      = aws_subnet.BB_PUB_SUBNET_2.id
  route_table_id = aws_route_table.BB_PUB_RT.id
}

resource "aws_route_table" "BB_PRIV_RT" {
  vpc_id = aws_vpc.BB_VPC.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.BB_NAT_GW.id
  }

  tags = {
    Name = "${var.vpc_name}-priv-rt"
  }
}

resource "aws_route_table_association" "BB_PRIV_RT_ASSOC_1" {
  subnet_id      = aws_subnet.BB_PRIV_SUBNET_1.id
  route_table_id = aws_route_table.BB_PRIV_RT.id
}

resource "aws_route_table_association" "BB_PRIV_RT_ASSOC_2" {
  subnet_id      = aws_subnet.BB_PRIV_SUBNET_2.id
  route_table_id = aws_route_table.BB_PRIV_RT.id
}

#################################################
# SECURITY GROUP
#################################################

resource "aws_security_group" "BB_SG" {
  name        = "${var.vpc_name}-sg"
  description = "Security group for ${var.vpc_name}"
  vpc_id      = aws_vpc.BB_VPC.id

  ingress {
    description = "Allow all inbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.vpc_name}-sg"
  }
}
