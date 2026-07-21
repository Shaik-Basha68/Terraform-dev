resource "aws_instance" "web" {
    ami = var.ami_id
    instance_type   = lookup(var.instance_type,terraform.workspace)
    vpc_security_group_ids = [aws_security_group.sg.id]
    tags = merge(
        local.common_tags,
        {
            Name    = "${local.common_name}"
        }
    )

    provisioner "local-exec"{
        command = "echo instance has been created ${self.tags["Name"]} and IP is: ${self.public_ip}"
        when = create
        on_failure = continue
    }

    provisioner "local-exec"{
        command = "echo instance has been deleted ${self.tags["Name"]} and IP is: ${self.public_ip}"
        when = destroy
        on_failure = continue
    }
/*
    connection {
    type     = "ssh"
      user     = "ubuntu"
      password = "DevOps321"
      host     = self.public_ip
    }

    provisioner "remote-exec" {
        inline = [
            "sudo apt install nginx -y",
            "sudo systemctl start nginx",
            "sudo systemctl enable nginx",
            "sudo systemctl status nginx"
        ]
        when    = create
        on_failure  = continue
    }

    provisioner "remote-exec" {
        inline = [
            "sudo systemctl stop nginx",
            "sudo systemctl status nginx"
        ]
        when    = destroy
        on_failure  = continue
    }*/
}