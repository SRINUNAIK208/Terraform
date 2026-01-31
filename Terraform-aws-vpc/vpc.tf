resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.environment}"
    }
  )
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags =  merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.environment}"
    }
  )
}

resource "aws_subnet" "public" {
  count      = length(var.public_subnet_cidrs)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.public_subnet_cidrs[count.index]
  availability_zone = slice(data.aws_availability_zones.available.names, 0, 2)[count.index]
  map_public_ip_on_launch = true
  tags =  merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.environment}-public-${slice(data.aws_availability_zones.available.names, 0, 2)[count.index]}"
    }
  )
}

resource "aws_subnet" "private" {
  count      = length(var.private_subnet_cidrs)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.private_subnet_cidrs[count.index]
  availability_zone = slice(data.aws_availability_zones.available.names, 0, 2)[count.index]
  tags =  merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.environment}-private-${slice(data.aws_availability_zones.available.names, 0, 2)[count.index]}"
    }
  )
}

resource "aws_subnet" "database" {
  count      = length(var.database_subnet_cidrs)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.database_subnet_cidrs[count.index]
  availability_zone = slice(data.aws_availability_zones.available.names, 0, 2)[count.index]
  tags =  merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.environment}-private-${slice(data.aws_availability_zones.available.names, 0, 2)[count.index]}"
    }
  )
}