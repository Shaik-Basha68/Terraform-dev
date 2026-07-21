variable "region" {
  type        = string
  default   =  "ap-south-1"
}

variable "environment" {
  type        = string
}
 variable "instance_type" {
  type        = string
}

variable  "ami_id" {
  type        = string
}


variable "project" {
  type        = string
  default     = "Crompton"
  description = "description"
}
variable "egress_from_port" {
  type        = number
  default   = 0
}

variable "egress_to_port" {
  type        = number
  default     = 0
  description = "description"
}

variable "egress_protocol" {
  type        = string
  default     = "-1"
  description = "description"
}

variable egress_cidr_blocks {
  type        = string
  default     = "0.0.0.0/0"
  description = "description"
}

variable "ingress_ports" {
  type        = list
}


variable "ingress_cidr_blocks" {
  type        = string
  default     = "0.0.0.0/0"
  description = "description"
}



