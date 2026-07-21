resource "aws_security_group" "web_sg" {
  name        = var.web_sg_name
  vpc_id      = data.aws_vpc.default.id

  dynamic "ingress" {
    for_each= toset(var.ingress_ports)
    content {
        from_port   = ingress.value
        to_port     = ingress.value
        protocol    = "tcp"
        cidr_blocks = [var.ingress_cidr_blocks]
        } 
  }
  egress {
    from_port   = var.egress_from_port
    to_port     = var.egress_to_port
    protocol    = var.egress_protocol
    cidr_blocks = [var.egress_cidr_blocks]
  }
    tags = merge(
        {
            Name = "${var.project_name}-${var.Environment}"
        },
        var.tags
    )
}
