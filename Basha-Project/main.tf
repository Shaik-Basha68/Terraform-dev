resource "aws_security_group" "web_sg" {
    count      = length(local.sg_name)
    name        = local.sg_name[count.index]
    vpc_id      = data.aws_vpc.default.id
    
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
    tags = merge(
        var.tags,
        local.common_tags,
        {
            Name = local.sg_name[count.index]
        }
    )
}