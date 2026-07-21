locals {
  vpc_id = data.aws_vpc.vpc.id
  common_name= "${var.project}-${terraform.workspace}"
  common_tags = {
    Project_Name = var.project
    Terraform   = true
  }
}
