# terraform-aws-infra

🚀 **Modular Terraform + Terragrunt infrastructure**

Infraestrutura moderna com VPC, EC2, ALB, Route53 e ECR automatizada via GitHub Actions, utilizando:

- Terraform 1.4.3
- Terragrunt 0.72.1
- AWS (Free Tier friendly)
- GitHub Actions com aprovação manual via issue

---

## 🧱 Arquitetura

```
AWS
├── VPC (com subnets públicas e privadas)
│   ├── Internet Gateway
│   └── Route Tables
├── EC2 (com SSM, SG e user_data)
├── ALB (HTTPS via ACM + DNS no Route53)
├── Route53 (com domínio personalizado)
└── ECR (repositório para imagens Docker)
```

---

## 📁 Estrutura de pastas

```
terraform-aws-infra/
├── modules/            # Módulos reutilizáveis (vpc, ec2, alb, ecr)
├── live/
│   └── dev/            # Ambiente dev com Terragrunt
│       ├── terragrunt.hcl
│       ├── vpc/
│       ├── ec2/
│       ├── alb/
│       └── ecr/
└── .github/workflows/  # GitHub Actions
```

---

## 🚀 Deploy via GitHub Actions

### ✅ Workflow único (`terragrunt-deploy.yml`)

- `terraform fmt` e `validate`
- `terragrunt plan`
- Aprovação manual via issue
- `terragrunt apply`

🔗 [Veja a pipeline rodando »](https://github.com/alissong/terraform-aws-infra/actions)

### 📸 Status & Badges

![Terraform](https://img.shields.io/badge/Terraform-1.4.3-blueviolet)
![Terragrunt](https://img.shields.io/badge/Terragrunt-0.72.1-informational)
![GitHub Actions](https://github.com/alissong/terraform-aws-infra/actions/workflows/terragrunt-deploy.yml/badge.svg)

---

## 📦 Como usar

```bash
git clone https://github.com/alissong/terraform-aws-infra.git
cd terraform-aws-infra/live/dev
terragrunt run-all apply
```

### Pré-requisitos
- Terraform >= 1.4.3
- Terragrunt >= 0.72.1
- AWS CLI configurado (`aws configure`)

---

## 🔐 Secrets necessários no GitHub

- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `TF_BUCKET`: Nome do S3 bucket com state
- `TF_LOCK_TABLE`: Nome da tabela DynamoDB com lock

---

## 💥 Destroy com segurança

Workflow `terragrunt-destroy.yml`:
- Executa `terragrunt run-all destroy`
- Inclui etapa de aprovação manual

---

## ✨ Créditos

Criado por [@alissong](https://github.com/alissong) como parte de um projeto de estudos DevOps com infraestrutura moderna, modular, segura e CI/CD completo.

---

## 📸 Screenshots

<img src="docs/assets/pipeline.png" alt="CI/CD" width="700">

<img src="docs/assets/nginx-site.png" alt="Portfolio Page" width="700">

---

## 🧪 Em breve

- Ambiente `stage` e `prod`
- Deploy de container via ECS ou EKS
- Monitoramento com CloudWatch e Datadog
- Dashboard com custos em tempo real

