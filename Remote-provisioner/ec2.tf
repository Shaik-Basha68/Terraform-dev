resource "aws_instance" "Cronmpton_EC2" {
    //depends_on= [aws.security_group.sg]
    ami = var.ami_id
    instance_type  = var.instance_type[var.Environment]
    subnet_id = aws_subnet.public_subnet[0].id
    vpc_security_group_ids = [aws_security_group.sg.id]
    tags = {    
        Name = "${local.Project_Name}-${var.Environment}"
    }
    provisioner "local-exec" {
        when = create
        on_failure = continue
        command = "echo 'EC2 Instance ${self.tags["Name"]} created with ID: ${self.id}'"
    }
}