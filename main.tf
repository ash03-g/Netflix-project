provider "aws" {
  region = var.aws
}



variable "aws" {
  default = "ap-south-1"
}

variable "ami" {
  default = "ami-02d26659fd82cf299"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "key_pair" {
  default = "testkeypair"
}

variable "instance_name" {
  default = ["Jenkins", "Tomcat-1", "Tomcat-2", "Monitoring Server"]
}

resource "aws_instance" "EC2" {
count = 4
  ami                    = var.ami
  instance_type          = var.instance_type
  key_pair               = var.key_pair
  vpc_security_group_ids = ["sg-0bee672f2eaf1aebf"]

  tags = {
    Name = var.instance_name[count.index]

  }
}
