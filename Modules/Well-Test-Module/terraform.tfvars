ami_id      = "ami-07a00cf47dbbc844c"
instance_type = "t3.micro"
web_sg_name  = "sg" 
egress_from_port = 0
egress_to_port = 0
egress_protocol = "-1"
egress_cidr_blocks = "0.0.0.0/0"
ingress_ports = [80,22,443,8080]
ingress_cidr_blocks = "0.0.0.0/0"  
project_name = "Sales-Project"
Environment = "dev"
tags = {
  "Owner" = "DevTeam"
  "CostCenter" = "Engineering"
}