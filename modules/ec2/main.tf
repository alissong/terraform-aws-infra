
terraform {
  backend "s3" {}
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_iam_role" "ec2_ssm_role" {
  name = "${var.instance_name}-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action = "sts:AssumeRole",
      Effect = "Allow",
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ssm_attach" {
  role       = aws_iam_role.ec2_ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_role_policy_attachment" "ecr_attach" {
  role       = aws_iam_role.ec2_ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}


resource "aws_security_group" "ec2_sg" {
  name        = "${var.instance_name}-sg"
  description = "Allow HTTP only"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTPS"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.instance_name}-sg"
  }
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  iam_instance_profile   = aws_iam_instance_profile.ec2_ssm_profile.name
  #user_data              = file("${path.module}/scripts/user_data.sh")
  user_data = <<-EOF
                #!/bin/bash
  
                # Atualiza os pacotes
                yum update -y
  
                # Instala Docker
                yum install -y docker
                systemctl enable docker
                systemctl start docker
                usermod -aG docker ec2-user
  
                # Instala Git
                yum install -y git
  
                # Instala dependências para NVM/Node.js
                yum install -y gcc-c++ make
  
                # Instala NVM (Node Version Manager)
                su - ec2-user -c "curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash"
  
                # Carrega NVM e instala Node.js LTS
                su - ec2-user -c "export NVM_DIR=\\\"\\$HOME/.nvm\\\" && \
                                  [ -s \\\"\\$NVM_DIR/nvm.sh\\\" ] && \. \\\"\\$NVM_DIR/nvm.sh\\\" && \
                                  nvm install --lts && \
                                  nvm use --lts && \
                                  node -v && npm -v"
  
                EOF

  user_data_replace_on_change = true

  tags = {
    Name = var.instance_name
  }
}

resource "aws_iam_instance_profile" "ec2_ssm_profile" {
  name = "${var.instance_name}-ssm-profile"
  role = aws_iam_role.ec2_ssm_role.name
}

#resource "aws_route53_record" "app_dns" {
#  zone_id = var.zone_id
#  name    = var.domain_name
#  type    = "A"
#  ttl     = 300
#  records = [aws_instance.web.public_ip]
#}
