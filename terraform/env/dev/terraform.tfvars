env = "dev"
region = "us-east-1"
vpc_cidr = "10.1.0.0/16"
public_subnets = ["10.1.1.0/24", "10.1.2.0/24"]
azs = ["us-east-1a", "us-east-1b"]
ami = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 in us-east-1
instance_type = "t2.micro"
tags = { Project = "guruprasad-project"; Environment = "dev" }
