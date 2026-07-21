variable  "ami_id" {
  type        = string
}

variable  "dev_instance_type" {
  type        = string
  default     = "t2.micro"
}

variable  "prod_instance_type" {
  type        = string
  default     = "t3.micro"
}

variable  "instance_name" {
  type        = list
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
  type        = list
}
variable "ingress_from_port" {
  type        = number
}
variable "ingress_to_port" {
  type        = number
}
variable "ingress_protocol" {
  type        = string
}
variable "ingress_cidr_blocks" {
  type        = list
}

variable "project_name" {
  type        = string
}
variable "environment" {
  type        = string
  default     = "dev"
}




