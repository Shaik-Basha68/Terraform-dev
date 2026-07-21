variable  "ami_id" {
  type        = string
}

variable "instance_type" {
  type = string
  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.large"], var.instance_type)
    error_message = "Valid values are: t3.micro, t3.small, or t3.large."
  }
}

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

variable "egress_cidr_blocks" {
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





