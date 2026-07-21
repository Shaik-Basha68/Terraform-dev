resource "aws_instance" "web" {
    count = length(var.instance_name)
    ami = var.ami_id
    instance_type = var.environment == "dev" ? var.dev_instance_type : var.prod_instance_type
    vpc_security_group_ids = [aws_security_group.web_sg[count.index].id]
    tags = {    
        Name = "${var.instance_name[count.index]}-${var.project_name}-${local.environment}"
    }

    provisioner "local-exec" {
        when    = create
        on_failure = continue
        command ="echo the instance ${self.web[count.index].name} is created and the instance ip is ${self.web[count.index].public_ip} "
    }

    provisioner "local-exec" {
        when    = destroy
        on_failure = continue
        command ="echo the instance ${self.web[count.index].name} is destroyed "
    }

}