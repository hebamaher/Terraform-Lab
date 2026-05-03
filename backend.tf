terraform {
  backend "s3" {
    bucket = "heba-terraform-state-bucket"
    key    = "dev/terraform.tfstate"
    region = "us-east-1"
  }
}