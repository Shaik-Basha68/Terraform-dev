resource "aws_security_group" "web_sg" {
    count = length(var.instance_name)
    name = "${var.instance_name[count.index]}-${var.web_sg_name}"
    description = "Security group for web servers"
    vpc_id = data.aws_vpc.default.id

    ingress {
        from_port   = var.ingress_from_port
        to_port     = var.ingress_to_port
        protocol    = var.ingress_protocol
        cidr_blocks = var.ingress_cidr_blocks
    }   

    egress {
        from_port   = var.egress_from_port
        to_port     = var.egress_to_port
        protocol    = var.egress_protocol
        cidr_blocks = var.egress_cidr_blocks
    }

    tags = {
        Name = "${var.instance_name[count.index]}-${var.project_name}-${var.web_sg_name}-${local.environment}"
    }
}