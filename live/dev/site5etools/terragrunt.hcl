include {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules/s3_cloudfront_site"
}

inputs = {
  bucket_name = "site5etools-paladindevs"
}