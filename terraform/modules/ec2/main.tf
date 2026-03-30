resource "aws_security_group" "instance_sg" {
  name        = "${var.name}-sg"
  description = "Allow HTTP and SSH"
  vpc_id      = var.vpc_id
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress { from_port = 0; to_port = 0; protocol = "-1"; cidr_blocks = ["0.0.0.0/0"] }
  tags = merge(var.tags, { Name = "${var.name}-instance-sg" })
}

resource "aws_instance" "web" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = element(var.subnet_ids, 0)
  security_groups        = [aws_security_group.instance_sg.id]
  associate_public_ip_address = true
  tags                   = merge(var.tags, { Name = "${var.name}-web" })
  user_data              = templatefile("${path.module}/startup.sh.tpl", { http_port = 80 })
}
