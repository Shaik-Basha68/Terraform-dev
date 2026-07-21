resource "aws_instance" "web" {
    for_each = var.instance_type 
    ami = var.ami_id
    instance_type = each.value
    vpc_security_group_ids = [aws_security_group.web_sg[each.key].id]
    tags = {    
        Name = "${each.key}-${var.project_name}-${local.environment}"
    }
}