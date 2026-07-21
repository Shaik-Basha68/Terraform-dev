vpc_cidrblock = "10.0.0.0/16"
vpc_instance_tenancy = "default"
Environment = "dev"
instance_type= {
    "dev" = "t2.micro"
    "prod" = "t3.micro"
}
public_subnet_cidrblocks = ["10.0.1.0/24","10.0.2.0/24"]
private_subnet_cidrblocks = ["10.0.3.0/24","10.0.4.0/24"]
default_route_cidr_block = "0.0.0.0/0"
ingress_rules =[22, 80, 443]
egress_from_port = 0
egress_to_port = 0      
egress_protocol = "-1"
egress_cidr_blocks = ["0.0.0.0/0"]
ami_id= "ami-07a00cf47dbbc844c"