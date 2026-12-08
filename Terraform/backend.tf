terraform {
  backend "s3" {
    bucket       = "my-tf-route-bucket"
    key          = "route/us-east-1/FGP/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}
