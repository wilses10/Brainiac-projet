provider "aws" {
  region  = "us-east-1"
  profile = "william"
}
terraform {
  backend "s3" {
    bucket = "samy19837"
    key    = "brainiac-web/state-file"
    region = "us-east-1"
  }
}