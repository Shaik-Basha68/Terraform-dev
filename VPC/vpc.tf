resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr_block
  instance_tenancy = "default"
  tags = {
    Name = var.vpc_name
  }
}

resource "aws_subnet" "aws_public" {
    count         = length(var.public_subnets_cidr_blocks)
  vpc_id        = aws_vpc.main.id
  cidr_block    = var.public_subnets_cidr_blocks[count.index]
    availability_zone = local.azs[count.index]
    map_public_ip_on_launch = true
}

resource "aws_subnet" "aws_private" {
    count         = length(var.private_subnets_cidr_blocks)
  vpc_id        = aws_vpc.main.id
  cidr_block    = var.private_subnets_cidr_blocks[count.index]
  availability_zone = local.azs[count.index]
  map_public_ip_on_launch = false
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "${var.vpc_name}-igw"
  }
}
 
 resource "aws_eip" "nat" {
  #count = length(var.private_subnets_cidr_blocks)
  domain = "vpc"
  tags = {
    Name = "${var.vpc_name}-nat-eip"
  }
}

resource "aws_nat_gateway" "nat" {
  #count = length(var.private_subnets_cidr_blocks)
  allocation_id = aws_eip.nat.id
  subnet_id = aws_subnet.aws_public[0].id
  tags = {
    Name = "${var.vpc_name}-nat-gw"
  }
  depends_on = [aws_internet_gateway.gw]
}

 resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "${var.vpc_name}-public-rt"
  }
 }
  
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "${var.vpc_name}-private-rt"
  }
}

resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.gw.id
}

resource "aws_route" "private_internet_access" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat.id
}

resource "aws_route_table_association" "public" {
  count          = length(var.public_subnets_cidr_blocks)
  subnet_id      = aws_subnet.aws_public[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
  count          = length(var.private_subnets_cidr_blocks)
  subnet_id      = aws_subnet.aws_private[count.index].id
  route_table_id = aws_route_table.private.id
}

resource "aws_vpc_peering_connection" "peer" {
  count = var.peering ? 1 : 0
  depends_on = [aws_vpc.main]
  vpc_id        = aws_vpc.main.id
  peer_vpc_id   = data.aws_vpc.selected.id
  auto_accept   = true
  tags = {
    Name = "${var.vpc_name}-peering-connection"
  }
}

resource "aws_route" "peer_route" {
  count = var.peering ? 1 : 0
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = data.aws_vpc.selected.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.peer[count.index].id
}

resource "aws_route" "peer_route_reverse" {
  count = var.peering ? 1 : 0
  route_table_id         = data.aws_route_tables.main.ids[count.index]
  destination_cidr_block = aws_vpc.main.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.peer[count.index].id
}

resource "aws_route" "peer_route_public" {
  count = var.peering ? 1 : 0
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = data.aws_vpc.selected.cidr_block 
  vpc_peering_connection_id = aws_vpc_peering_connection.peer[count.index].id
}