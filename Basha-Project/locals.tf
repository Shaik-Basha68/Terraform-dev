locals {
    common_tags = {
            Terraform = "true"
            Project = "${var.project_name}"
            Environment = "${var.Environment}"
        }
    sg_name = [for name in var.web_sg_name : "${var.project_name}-${var.Environment}-${name}"]
}