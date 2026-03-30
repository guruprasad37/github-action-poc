terraform {
  required_version = ">= 1.3.0"
  required_providers {
    aws = { source = "hashicorp/aws"; version = ">= 5.0" }
  }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source        = "../../modules/vpc"
  name          = "${var.env}-vpc"
  vpc_cidr      = var.vpc_cidr
  azs           = var.azs
  public_subnets = var.public_subnets
  tags          = var.tags
}

module "ec2" {
  source       = "../../modules/ec2"
  name         = "${var.env}-web"
  vpc_id       = module.vpc.vpc_id
  subnet_ids   = module.vpc.public_subnet_ids
  ami          = var.ami
  instance_type= var.instance_type
  tags         = var.tags
}

module "alb" {
  source      = "../../modules/alb"
  name        = "${var.env}-alb"
  vpc_id      = module.vpc.vpc_id
  subnet_ids  = module.vpc.public_subnet_ids
  instance_id = module.ec2.instance_id
  tags        = var.tags
}

output "alb_dns_name" {
  value = module.alb.alb_dns_name
}
