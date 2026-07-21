variable  "ami_id" {
  type        = string
 
}

variable "instance_type" {
  type = string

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

