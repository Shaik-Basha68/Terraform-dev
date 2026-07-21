variable "vpc_cidr_block" {
    default = "10.0.0.0/16"
    type  = string
}
 variable "vpc_name" {
    default = "main-vpc"
    type  = string
 }

 variable "public_subnets_cidr_blocks" {
    default = ["10.0.1.0/24","10.0.2.0/24"]
    type  = list(string)
 }      

 variable "private_subnets_cidr_blocks" {
    default = ["10.0.3.0/24","10.0.4.0/24"]
    type  = list(string)
 }

 variable "peering" {
   type = bool
   default = true
 } 