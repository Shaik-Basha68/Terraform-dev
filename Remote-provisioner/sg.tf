resource "aws_security_group" "sg" {
    name = "${local.Project_Name}-SG"
    description = "Security group for ${local.Project_Name} project"
    vpc_id = aws_vpc.amazon_vpc.id

    dynamic "ingress" {
        for_each = var.ingress_rules
        content {
            from_port = ingress.value
            to_port = ingress.value
            protocol = "tcp"
            cidr_blocks = ["0.0.0.0/0"]
        }
    }
    egress {
        from_port = var.egress_from_port
        to_port =  var.egress_to_port
        protocol = var.egress_protocol
        cidr_blocks = var.egress_cidr_blocks  
    }

    tags = {
        Name = "${local.Project_Name}-SG"
    }

    provisioner "local-exec" {
        when = create
        on_failure = continue
        command = "echo 'Security Group ${self.name} created with ID: ${self.id}'"
    }   
}