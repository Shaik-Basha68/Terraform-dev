variable "web_sg_name" {
  type        = string
}
variable "egress_from_port" {
  type        = number
}

variable "egress_to_port" {
  type        = number
}

variable "egress_protocol" {
  type        = string
}

variable egress_cidr_blocks {
  type        = string
}

variable "ingress_ports" {
  type        = list
}


variable "ingress_cidr_blocks" {
  type        = string
}
variable "project_name" {
  type        = string
}
variable "Environment" {
  type        = string
}


variable "tags" {
  type        = map(string)
  default     = {}
}

