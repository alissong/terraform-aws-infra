include {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules/ecr"
}

inputs = {
  repository_name = "personal-web"
  tags = {
    Project = "Portfolio"
    Owner   = "alissong"
  }
}
