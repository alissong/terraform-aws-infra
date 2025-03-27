
include {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules/alb"
}

locals {
  alb_enabled = true # ✅ Set to false to disable the ALB
}

dependency "vpc" {
  config_path = "../vpc"
  mock_outputs = {
    vpc_id = "vpc-mock"
    public_subnet_ids = ["subnet-mock-a", "subnet-mock-b"]
  }
}

dependency "ec2" {
  config_path = "../ec2"
  mock_outputs = {
    instance_id = "i-mock"
    ec2_sg_id   = "sg-mock"
  }
}

#dependencies {
#  paths = [
#    "../ec2/site-docker"
#    # adicionar outros se existirem
#  ]
#}

inputs = {
  name              = "devops-alb"
  vpc_id            = dependency.vpc.outputs.vpc_id
  subnet_ids        = dependency.vpc.outputs.public_subnet_ids
  security_group_id = dependency.ec2.outputs.ec2_sg_id
  certificate_arn   = "arn:aws:acm:us-east-1:338846672827:certificate/5591839b-8804-4ca9-a133-4203d80aa6eb"
  instance_id       = dependency.ec2.outputs.instance_id
  domain_name       = "dev.paladindevs.com"
  zone_id           = "Z03811502H6WRWQBWCZCJ"
}
