
variable "region" { default = "ap-south-1" }
variable "env" {}
variable "vpc_cidr" {}
variable "public_subnets" { type = list(string) }
variable "private_subnets" { type = list(string) }
variable "instance_type" {}
