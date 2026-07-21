data "aws_ssm_parameter" "default" {
  name = "/${var.project_name}/${var.Environment}/bastion"
}