terraform {
  backend "s3" {
    bucket = "pradeepg-s3-demo-xyz"
    key    = "jenkins/terraform.tfstate"
    region = "us-east-1"

  }
}