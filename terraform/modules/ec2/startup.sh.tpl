#!/bin/bash
sudo yum update -y || true
sudo yum install -y python3 nginx git
cat > /var/www/html/index.html <<EOF
<html><head><title>Guruprasad CV</title></head><body><h1>Guruprasad Bhat</h1><p>Cloud Engineer with AWS/Terraform/CI/CD expertise.</p></body></html>
EOF
sudo systemctl enable nginx --now
