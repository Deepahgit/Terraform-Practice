terraform {
  backend "s3" {
    bucket  = "conv-terraform-state-preprod"
    key     = "pre-prod/terraform.tfstate"
    region = "ap-south-2"
    encrypt = true
  }
}
