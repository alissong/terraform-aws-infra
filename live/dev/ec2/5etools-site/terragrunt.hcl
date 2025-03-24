
include {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../../modules/ec2"
}

dependency "vpc" {
  config_path = "../../vpc"

  mock_outputs = {
    vpc_id              = "vpc-mock"
    public_subnet_ids   = ["subnet-mock-a", "subnet-mock-b"]
    private_subnet_id   = "subnet-mock-private"
  }
}

inputs = {
  instance_name = "ec2-5etools-site"
  instance_type = "t2.micro"
  subnet_id = dependency.vpc.outputs.public_subnet_ids[0]
  vpc_id        = dependency.vpc.outputs.vpc_id
  domain_name   = "5etools.paladindevs.com"
  zone_id       = "Z03811502H6WRWQBWCZCJ"
  tags = {
    Name = "ec2-5etools-site"
  }
}



