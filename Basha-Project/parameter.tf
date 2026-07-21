resource "aws_ssm_parameter" "default" {
    count = length(var.web_sg_name)
  name  = "/${var.project_name}/${var.Environment}/${var.web_sg_name[count.index]}"
  type  = "String"
  value = aws_security_group.web_sg[count.index].id
}