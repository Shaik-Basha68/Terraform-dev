resource "aws_instance" "web_app" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [data.aws_ssm_parameter.default.value]
  tags = merge(
    {
      Name        = "${var.instance_name}-bastion"
      Project     = "${var.project_name}"
      Environment = "${var.Environment}"
    },
    var.tags

  )
}