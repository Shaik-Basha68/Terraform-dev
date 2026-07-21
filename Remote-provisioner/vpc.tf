resource "aws_vpc" "amazon_vpc" {
    cidr_block = var.vpc_cidrblock
    instance_tenancy = var.vpc_instance_tenancy
    tags =merge(
        var.vpc_tags,
        {
            Name = "${local.Project_Name}-VPC"
        }
    )
       

}

resource "aws_internet_gateway" "igw" {
    vpc_id= aws_vpc.amazon_vpc.id
    tags = {
        Name = "${local.Project_Name}-IGW"
    }
}

resource "aws_eip" "nat_eip" {
    tags = {
        Name = "${local.Project_Name}-NAT-EIP"
    }
}

resource "aws_nat_gateway" "nat_gw" {
    depends_on = [aws_internet_gateway.igw]
    allocation_id = aws_eip.nat_eip.id
    subnet_id = aws_subnet.public_subnet[0].id
    tags = {
        Name = "${local.Project_Name}-NAT-GW"
    }
}


resource "aws_subnet" "public_subnet" {
    count = length(var.public_subnet_cidrblocks)
    vpc_id = aws_vpc.amazon_vpc.id
    cidr_block = var.public_subnet_cidrblocks[count.index]
    availability_zone = local.azs[count.index]
    map_public_ip_on_launch = true  
    tags = {
        Name = "${local.Project_Name}-Public-Subnet-${count.index + 1}"
    }
}


resource "aws_subnet" "private_subnet" {
    count = length(var.private_subnet_cidrblocks)
    vpc_id = aws_vpc.amazon_vpc.id
    cidr_block = var.private_subnet_cidrblocks[count.index]
    availability_zone = local.azs[count.index]
    tags = {
        Name = "${local.Project_Name}-Private-Subnet-${count.index + 1}"
    }
}

resource "aws_route_table" "public_rt" {
    vpc_id = aws_vpc.amazon_vpc.id
    tags = {
        Name = "${local.Project_Name}-Public-RT"
    }
}
resource "aws_route_table" "private_rt" {
    vpc_id = aws_vpc.amazon_vpc.id
    tags = {
        Name = "${local.Project_Name}-Private-RT"
    }
}

resource "aws_route" "public_route" {
    route_table_id = aws_route_table.public_rt.id
    destination_cidr_block = "${var.default_route_cidr_block}"
    gateway_id = aws_internet_gateway.igw.id
}

resource "aws_route" "private_route" {
    route_table_id = aws_route_table.private_rt.id
    destination_cidr_block = "${var.default_route_cidr_block}"
    nat_gateway_id = aws_nat_gateway.nat_gw.id
}

resource "aws_route_table_association" "public_rt_assoc" {
    count = length(var.public_subnet_cidrblocks)
    subnet_id = aws_subnet.public_subnet[count.index].id
    route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "private_rt_assoc" {
    count = length(var.private_subnet_cidrblocks)
    subnet_id = aws_subnet.private_subnet[count.index].id
    route_table_id = aws_route_table.private_rt.id
}
