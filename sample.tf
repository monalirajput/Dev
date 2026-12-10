resource "aws_instance" "myec2" {
  count                  = 2
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
  availability_zone      = local.availability_zone
}

resource "aws_instance" "myec2-2" {
  ami                    = data.aws_ami.myami.id
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids

  tags = var.tags
}

resource "aws_instance" "myec2-3" {
  ami                    = data.aws_ami.myami.id
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.mysecuritygroup.id]
  tags                   = var.tags
  depends_on             = [aws_security_group.mysecuritygroup]
}




data "aws_ami" "myami" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

