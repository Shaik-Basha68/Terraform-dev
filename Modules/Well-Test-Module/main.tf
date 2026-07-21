# module "vpc" {
#     source = "../VPC"
#     project_name    =   var.project_name
#     Environment     =   var.Environment
# }
# # 

module "ec2" {
    source = "../ec2"
    ami_id          =   var.ami_id
    instance_type   =   var.instance_type
    project_name    =   var.project_name
    Environment     =   var.Environment
    tags            =   var.tags
    depends_on = [module.sg]
}

module "sg" {
    source = "../Sg"
    project_name    =   var.project_name
    Environment     =   var.Environment
    egress_from_port =   var.egress_from_port
    egress_to_port   =   var.egress_to_port
    egress_protocol  =   var.egress_protocol
    egress_cidr_blocks = var.egress_cidr_blocks
    ingress_ports = var.ingress_ports
    ingress_cidr_blocks = var.ingress_cidr_blocks
    web_sg_name = var.web_sg_name
    tags            =   var.tags
}