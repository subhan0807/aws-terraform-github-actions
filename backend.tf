terraform {
  backend "s3" {
    bucket       = "subhan0807-project03-tfstate-633800810522"
    key          = "project03/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
