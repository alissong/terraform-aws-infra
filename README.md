# terraform-aws-infra

> Infrastructure as Code (IaC) project to deploy a personal portfolio using AWS services and Terraform with Terragrunt.

## 🌐 Overview

This project provisions a complete infrastructure to host a static portfolio website on an EC2 instance, fronted by an Application Load Balancer (ALB) with HTTPS using AWS Certificate Manager (ACM). It includes a Route 53 DNS setup with a custom domain.

## ⚙️ Technologies Used

- **Terraform** & **Terragrunt**
- **AWS EC2**
- **Application Load Balancer (ALB)**
- **Route 53** (DNS zone + alias records)
- **ACM** (for HTTPS)
- **SSM** (for SSH-less access to EC2)
- **Amazon Linux 2023**
- **GitHub Actions** (for CI/CD - coming soon)

## 🌎 Infrastructure Layout

```
terraform-aws-infra/
├── modules/
│   ├── vpc/
│   ├── ec2/
│   └── alb/
└── live/
    ├── dev/
    │   ├── vpc/
    │   ├── ec2/
    │   └── alb/
    └── remote-state/
```

## 🏠 Resources Created

- VPC with public and private subnets
- EC2 instance with Amazon Linux 2023 and Nginx installed
- ALB with HTTPS listener and ACM certificate
- Route53 record pointing to ALB
- IAM roles for EC2 with SSM permissions

## 🎯 Domain Used

> `dev.paladindevs.com` (custom domain configured in Route 53)

## 🌍 Website Preview

The deployed portfolio features:

- Animated nerdy background
- Profile photo and description
- Tech stack using badges

## ✅ Getting Started

### 1. Clone this repo
```bash
git clone https://github.com/youruser/terraform-aws-infra.git
cd terraform-aws-infra
```

### 2. Configure Backend and Variables
Ensure you have a bucket and DynamoDB table created for remote state.
You may use `live/remote-state` for this.

### 3. Deploy infrastructure
```bash
cd live/dev/vpc
terragrunt apply

cd ../ec2
terragrunt apply

cd ../alb
terragrunt apply
```

### 4. Upload Static Site Files
Your `index.html` and assets should be inside `/usr/share/nginx/html` on the EC2 instance.
Use `AWS SSM Session Manager` to access the instance.

### 5. Access your portfolio
Go to `https://dev.paladindevs.com`

## 🚧 CI/CD with GitHub Actions
GitHub Actions is configured in `.github/workflows/terraform.yml` to automate Terraform plan/apply on `push` to `main`.

> ⚠️ You must configure GitHub Secrets:
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`

## 🚫 How to Avoid Charges
- Shut down EC2 when not in use
- Use `terragrunt destroy` on `alb`, `ec2`, and `vpc` in that order
- Monitor free tier usage in AWS Console

## 🎓 License
MIT License.

---
Made with ❤️ by Alisson Souza. Deploying greatness to the cloud 🚀

