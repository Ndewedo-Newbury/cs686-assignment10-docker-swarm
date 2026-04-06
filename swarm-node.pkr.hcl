packer {
  required_plugins {
    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = "~> 1"
    }
  }
}
variable "aws_region" {
  default = "us-west-2"
}

variable "instance_type" {
  default = "t3.micro"
}

source "amazon-ebs" "ubuntu2204_docker" {
  region        = var.aws_region
  instance_type = var.instance_type

  source_ami_filter {
    filters = {
      name                = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
      virtualization-type = "hvm"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  ssh_username    = "ubuntu"
  ami_name        = "cs686-docker-ami-${formatdate("YYYYMMDDhhmmss", timestamp())}"
  ami_description = "Ubuntu 22.04"

  tags = {
    Project = "cs686-assignment10"
    Base    = "Ubuntu2204"
  }
}

build {
  sources = ["source.amazon-ebs.ubuntu2204_docker"]

  provisioner "shell" {
    script          = "docker-swarm.sh"
    execute_command = "bash '{{.Path}}'"
  }
}