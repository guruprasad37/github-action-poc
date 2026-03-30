variable "env" { type = string }
variable "region" { type = string }
variable "vpc_cidr" { type = string }
variable "public_subnets" { type = list(string) }
variable "azs" { type = list(string) }
variable "ami" { type = string }
variable "instance_type" { type = string }
variable "tags" { type = map(string) default = {} }
