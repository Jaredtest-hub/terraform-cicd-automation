terraform {
  backend "s3" {
    bucket       = "jared-cicd-terraform-state-366554472163-ap-southeast-2"
    key          = "terraform-cicd-automation/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}