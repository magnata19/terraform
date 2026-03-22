terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.27"
    }
  }

  required_version = ">= 0.12"
}

provider "aws" {
  profile = "default"
  region  = "us-west-2"
}

resource "aws_instance" "ec2-server" {
  ami           = "ami-03caad32a158f72db"
  instance_type = "t2.micro"
  key_name      = "iac_alura"
  tags = {
    Name = "EC2 Server"
  }
}
