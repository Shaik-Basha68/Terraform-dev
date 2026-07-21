data "aws_availability_zones" "available" {
    state = "available"
}

 data "aws_ssm_parameter" "default" {
     name = "/${var.project_name}/${var.Environment}/sg_id"
 }
