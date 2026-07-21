resource "aws_security_group" "sg" {
  name        = local.common_name
  vpc_id      = local.vpc_id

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
    tags = merge (
        local.common_tags,
        {
            Name="${local.common_name}-tfvars-sg"
        }

    )
}
