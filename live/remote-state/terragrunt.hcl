
include {
  path = find_in_parent_folders("root.hcl")
}

locals {
  bucket_name     = "terraform-state-alisson"
  dynamodb_table  = "terraform-locks-alisson"
  environment     = "dev"
}


terraform {
  source = "../../modules/remote_state"
}

inputs = {
  bucket_name    = local.bucket_name
  dynamodb_table = local.dynamodb_table
  environment    = local.environment
}
