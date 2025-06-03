
remote_state {
  backend = "s3"
  config = {
    bucket         = "terraform-state-alisson"
    key            = "${path_relative_to_include()}/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks-alisson"
    encrypt        = true
  }
}

locals {
  bucket_name     = "terraform-state-alisson"
  dynamodb_table  = "terraform-locks-alisson"
  environment     = "dev"
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite"
  contents  = <<EOF
provider "aws" {
  region = "us-east-1"
}
EOF
}
