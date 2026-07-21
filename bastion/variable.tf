variable "ami_id" {
  type = string
}

variable "instance_type" {
  type = string
  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.large"], var.instance_type)
    error_message = "Valid values are: t3.micro, t3.small, or t3.large."
  }
}

variable "instance_name" {
  type = string
}

variable "project_name" {
  type = string
}
variable "Environment" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}   