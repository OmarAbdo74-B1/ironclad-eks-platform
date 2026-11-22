terraform {
  backend "s3" {
    bucket       = "ironclad-tfstate-249838874972"
    key          = "bootstrap/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
