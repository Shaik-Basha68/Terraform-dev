resource "aws_instance" "web" {
    ami                    = var.ami_id
    instance_type          = var.instance_type
    vpc_security_group_ids = [data.aws_ssm_parameter.default.value]
    
    tags = merge(
        {
            Name = "${var.project_name}-${var.Environment}"
        },
        var.tags
    )
}