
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
  default = "terra-key"
}

variable "ami" {
  type    = string
  default = "ami-0f3cf53976cd62294"
}

variable "ami2" {
  type    = string
  default = "ami-df6f3c79"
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