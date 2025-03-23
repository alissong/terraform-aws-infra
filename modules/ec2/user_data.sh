#!/bin/bash
yum update -y
yum install -y nginx
systemctl start nginx
systemctl enable nginx
echo "<h1>Hello from DevOps EC2 via SSM - paladindevs.com</h1>" > /usr/share/nginx/html/index.html
