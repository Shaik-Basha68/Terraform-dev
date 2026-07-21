resource "aws_ssm_parameter" "foo" {
  name  = "/${var.project_name}/${var.Environment}/sg_id"
  type  = "String"
  value = "${aws_security_group.web_sg.id}"
}