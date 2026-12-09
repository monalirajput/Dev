
terraform {
  backend "s3" {
    bucket = "terraform-state-monali"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}

provider "aws" {
  region = var.region
}

resource "aws_instance" "myec2" {
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids

  tags = var.tags
}

output "instance_id" {
  value       = aws_instance.myec2.id
  description = "The ID of the created EC2 instance"
}

output "instance_public_ip" {
  value       = aws_instance.myec2.public_ip
  description = "The public IP address of the created instance"
}

variable "type" {
  type    = string
  default = "t3.micro"
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "key_name" {
  type    = string
  default = "tarra-key"
}

variable "ami" {
  type    = string
  default = "ami-0f3cf53976cd62294"
}

variable "vpc_security_group_ids" {
  type    = list(string)
  default = ["sg-0ac4eb4f2faf2a0fe"]
}

variable "tags" {
  type = map(string)

  default = {
    Name       = "myec2instance"
    name       = "Monali"
    department = "AIDS"
    project    = "AWS"
  }
}
