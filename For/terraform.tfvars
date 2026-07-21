ami_id      = "ami-07a00cf47dbbc844c"
instance_type = {
  dev = "t3.micro"
  prod = "t3.large"
  test = "t3.small"
}
web_sg_name  = "sg" 
egress_from_port = 0
egress_to_port = 0
egress_protocol = "-1"
egress_cidr_blocks = ["0.0.0.0/0"]
ingress_from_port = 0
ingress_to_port = 0
ingress_protocol = "-1"
ingress_cidr_blocks = ["0.0.0.0/0"]   
project_name = "Sales-Project"
environment = "dev"