#!/bin/bash

# Atualiza os pacotes e instala o Docker
yum update -y
yum install -y docker

# Ativa e inicia o serviço do Docker
systemctl enable docker
systemctl start docker

# Adiciona o usuário ec2-user ao grupo docker (opcional, caso vá usar manualmente depois)
usermod -aG docker ec2-user
