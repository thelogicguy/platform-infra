locals {
    public_subnets = {
        for index, az in var.availability_zones :
        az => var.public_subnet_cidrs[index]
    }

    private_subnets = {
        for index, az in var.availability_zones :
        az => var.private_subnet_cidrs[index]
    }

    common_tags = merge(var.tags, {
        Project = "eks-gitops-portfolio"
        Environment = var.environment
    })
}

resource "aws_vpc" "this" {
    cidr_block           = var.vpc_cidr
    enable_dns_hostnames = true
    enable_dns_support   = true

    tags = merge(local.common_tags, {
        Name = "${var.environment}-vpc"
    })
}

resource "aws_internet_gateway" "this" {
    vpc_id = aws_vpc.this.id

    tags = merge(local.common_tags, {
        Name = "${var.environment}-internet-gateway"
    })
}

# Public subnets, Internet-facing load balancers and NAT gateways.
resource "aws_subnet" "public" {
    for_each = local.public_subnets

    vpc_id = aws_vpc.this.id
    availability_zone = each.key
    cidr_block = each.value
    map_public_ip_on_launch = true

    tags = merge(local.common_tags, {
        Name = "${var.environment}-public-${each.key}"
        "kubernetes.io/cluster/${var.cluster_name}" = "shared"
        "kubernetes.io/role/elb" = "1"
    })
}

# Private subnets, EKS worker nodes and workloads.
resource "aws_subnet" "private" {
    for_each = local.private_subnets

    vpc_id = aws_vpc.this.id
    availability_zone = each.key
    cidr_block = each.value
    map_public_ip_on_launch = false

    tags = merge(local.common_tags, {
        Name = "${var.environment}-private-${each.key}"
        "kubernetes.io/cluster/${var.cluster_name}" = "shared"
        "kubernetes.io/role/internal-elb" = "1"
    })
}

# One public route table shared by all public subnets.
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  tags = merge(local.common_tags, {
    Name = "${var.environment}-public-rt"
  })
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this.id
}

resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}

# Allocate one Elastic IP for each NAT gateway.
resource "aws_eip" "nat" {
  for_each = aws_subnet.public

  domain = "vpc"

  tags = merge(local.common_tags, {
    Name = "${var.environment}-nat-eip-${each.key}"
  })
}

# One NAT gateway per AZ for zone-independent outbound access.
resource "aws_nat_gateway" "this" {
  for_each = aws_subnet.public

  allocation_id = aws_eip.nat[each.key].id
  subnet_id     = each.value.id

  depends_on = [aws_internet_gateway.this]

  tags = merge(local.common_tags, {
    Name = "${var.environment}-nat-${each.key}"
  })
}

# Each private subnet gets its own route table and same-AZ NAT gateway.
resource "aws_route_table" "private" {
  for_each = aws_subnet.private

  vpc_id = aws_vpc.this.id

  tags = merge(local.common_tags, {
    Name = "${var.environment}-private-rt-${each.key}"
  })
}

resource "aws_route" "private_nat" {
  for_each = aws_subnet.private

  route_table_id         = aws_route_table.private[each.key].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.this[each.key].id
}

resource "aws_route_table_association" "private" {
  for_each = aws_subnet.private

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private[each.key].id
}