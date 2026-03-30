env = "test"
region = "us-east-1"
vpc_cidr = "10.2.0.0/16"
public_subnets = ["10.2.1.0/24", "10.2.2.0/24"]
azs = ["us-east-1a", "us-east-1b"]
ami = "ami-0c55b159cbfafe1f0"
instance_type = "t2.micro"
tags = { Project = "guruprasad-project"; Environment = "test" }
