variable "region" {
  type        = string
  default   =  "ap-south-1"
}


 variable "instance_type" {
  type        = map
  default = {
    dev = "t2.micro",
    prod = "t3.large",
    staging = "t3.micro"
  }
}

variable  "ami_id" {
  type        = string
  default   = "ami-07a00cf47dbbc844c"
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
  default     = [80,22,443,8080]
}


variable "ingress_cidr_blocks" {
  type        = string
  default     = "0.0.0.0/0"
  description = "description"
}



