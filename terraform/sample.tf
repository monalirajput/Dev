provider "aws" {
    region = "us-east-1"
}
resources "aws_instance" "myec2" {
    ami = "ami-03131b864b200af53"
    instance_type = "t3.micro"
    key_name = "terra-key"
    vpc_security_groups_ids = ["sg-0ac4eb4f2faf2a0fe"]
    tags = {
      Name = "myec2instance"
      name = "Monali"
      department = "AIDS"
      project = "AWS"
    }
}