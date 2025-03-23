
include {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules/ec2"
}

dependency "vpc" {
  config_path = "../vpc"
}

inputs = {
  instance_name = "devops-ec2"
  instance_type = "t2.micro"
  subnet_id = dependency.vpc.outputs.public_subnet_ids[0]
  vpc_id        = dependency.vpc.outputs.vpc_id
  domain_name   = "dev.paladindevs.com"
  zone_id       = "Z03811502H6WRWQBWCZCJ"
}



