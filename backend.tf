terraform {
  backend "s3" {
    bucket = "spiderman-terraform1"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}
