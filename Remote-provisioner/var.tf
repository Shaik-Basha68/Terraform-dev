variable  "vpc_cidrblock" {
  type        = string
}

variable  "vpc_instance_tenancy" {
  type        = string
}

variable  "vpc_tags" {
  type        = map(string)
    default     = {}
}

variable "vpc_name" {
  type        = string
  default     = " "
}   

variable "Project_Name" {
  type        = string
  default     = " "
}

variable "Environment" {
  type        = string

}


variable "public_subnet_cidrblocks" {
  type        = list(string)
}

variable "private_subnet_cidrblocks" {
  type        = list(string)
}

variable "default_route_cidr_block" {
  type        = string
}

variable "ingress_rules" {
  type = list
}

variable "egress_from_port" {
  type = number
}
variable "egress_to_port" {
  type = number
}
variable "egress_protocol" {
  type = string
}
variable "egress_cidr_blocks" {
  type = list(string)
}

variable "instance_type" {
  type        = map(string)
}
variable "ami_id" {
  type = string
}
