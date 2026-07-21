resource "aws_ssm_parameter" "foo" {
  name  = "/${var.project_name}/${var.Environment}/vpc_id"
  type  = "String"
  value = "${aws_vpc.main.id}"
}